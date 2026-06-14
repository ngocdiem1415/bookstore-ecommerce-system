package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.exception.InvoiceAccessDeniedException;
import vn.edu.hcmuaf.fit.bookstore.exception.InvoiceNotFoundException;
import vn.edu.hcmuaf.fit.bookstore.mapper.InvoiceMapper;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;

import java.util.Collections;
import java.util.List;
import java.util.Optional;

@Slf4j
@Service
@RequiredArgsConstructor
public class InvoiceService {
    private final InvoiceRepository invoiceRepository;
    private final PaymentRepository paymentRepository;
    private final ReviewService reviewService;
    private final InvoiceMapper invoiceMapper;
    private final BookRepository bookRepository;


    @Transactional(readOnly = true)
    public List<Invoice> findByUser(int uId) {
        return invoiceRepository.findByUId(uId);
    }

    @Transactional(readOnly = true)
    public Invoice findById(int id) {
        return invoiceRepository.findById(id).orElse(null);
    }

    @Transactional(readOnly = true)
    public List<InvoiceResponseDTO> findByStatus(int userId, String status) {
        List<Invoice> invoices = invoiceRepository.findByStatus(userId, status);
        return invoices.stream()
                .map(invoice -> {
                    boolean hasReview = reviewService.hasReviewedInvoice(
                            userId,
                            invoice.getInvoiceId()
                    );
                    return invoiceMapper.toResponseDTO(invoice, hasReview);
                })
                .toList();
    }

    @Transactional(readOnly = true)
    public List<Invoice> findByBookTitle(int userId, String title) {
        return invoiceRepository.findByBookTitle(userId, title);
    }

    @Transactional(readOnly = true)
    public List<InvoiceResponseDTO> searchInvoices(int userId, String keyword) {
        List<Invoice> invoices = invoiceRepository.findByBookTitle(userId, keyword);
        return invoices.stream()
                .map(invoice -> {
                    boolean hasReview = reviewService.hasReviewedInvoice(
                            userId,
                            invoice.getInvoiceId()
                    );
                    return invoiceMapper.toResponseDTO(invoice, hasReview);
                })
                .toList();
    }

    @Transactional(readOnly = true)
    public InvoiceResponseDTO getInvoiceDetail(int userId, int invoiceId) {
        Invoice invoice = findById(invoiceId);
        if (invoice == null) {
            throw new InvoiceNotFoundException(invoiceId);
        }

        if (invoice.getUser().getUid() != userId) {
            throw new InvoiceAccessDeniedException();
        }
        boolean hasReview = reviewService.hasReviewedInvoice(userId, invoiceId);
        return invoiceMapper.toResponseDTO(invoice, hasReview);
    }

    @Transactional
    public void cancelInvoiceById(int invoiceId) {
        Invoice invoice = findById(invoiceId);
        if (invoice == null) {
            throw new RuntimeException("Invoice not found");
        }
        if (invoice.getStatus() == OrderStatus.Cancelled) {
            return;
        }
        // Hoàn lại tồn kho
        for (InvoiceDetail detail : invoice.getInvoiceDetails()) {
            Book book = detail.getBook();
            if (book != null) {
                book.setStockQuantity(
                        book.getStockQuantity() + detail.getQuantity()
                );
                bookRepository.save(book);
            }
        }

        Payment payment = paymentRepository.findByInvoice_InvoiceId(invoiceId);
        if (payment != null) {
            if (payment.getPaymentStatus() == PaymentStatus.Pending ||
                    payment.getPaymentStatus() == PaymentStatus.Failed) {
                payment.setPaymentStatus(PaymentStatus.Failed);
            } else {
                payment.setPaymentStatus(PaymentStatus.Refunded);
            }
            paymentRepository.save(payment);
        }
        invoice.setStatus(OrderStatus.Cancelled);
        invoiceRepository.save(invoice);
    }

    @Transactional(readOnly = true)
    public List<InvoiceResponseDTO> getInvoicesWithReview(Integer userId) {
        List<Invoice> invoices = invoiceRepository.findByUId(userId);
        return invoices.stream()
                .map(invoice -> {
                    boolean hasReview = reviewService.hasReviewedInvoice(
                            userId,
                            invoice.getInvoiceId()
                    );
                    return invoiceMapper.toResponseDTO(invoice, hasReview);
                })
                .toList();
    }

    public List<Integer> getListYear() {
        List<Integer> listAllYear = invoiceRepository.getListYear();
        Collections.sort(listAllYear);
        return listAllYear;
    }


    @Transactional(readOnly = true)
    public List<Invoice> findAllForAdmin() {
        return invoiceRepository.findAllByOrderByOrderDateDesc();
    }

    @Transactional(readOnly = true)
    public List<Invoice> findRecentOrders() {
        return invoiceRepository.findRecentInvoices(
                PageRequest.of(0, 10)
        );
    }

    @Transactional
    public Invoice updateStatus(Integer id, String status) {
        Invoice invoice = findById(id);
        if (invoice == null) throw new RuntimeException("Invoice not found: " + id);
        try {
            OrderStatus newStatus = OrderStatus.valueOf(status);
            if (newStatus == OrderStatus.Completed) {
                Payment payment = paymentRepository.findByInvoice_InvoiceId(id);
                if (payment == null || payment.getPaymentStatus() != PaymentStatus.Completed) {
                    throw new RuntimeException("Đơn hàng chưa thanh toán. Không thể chuyển sang trạng thái Hoàn thành.");
                }
                invoice.setCompletionDate(java.time.LocalDateTime.now());
            }
            invoice.setStatus(newStatus);
        } catch (IllegalArgumentException e) {
            throw new RuntimeException("Invalid status: " + status);
        }
        return invoiceRepository.save(invoice);
    }
//
//
//    @Transactional
//    public void updatePayment(Integer orderId, String paymentMethod, String paymentStatus) {
//        Payment payment = paymentRepository.findByInvoice_InvoiceId(orderId);
//        if (payment == null) throw new RuntimeException("Payment not found for order: " + orderId);
//
//        // Map String → Integer cho paymentMethod
//        if (paymentMethod != null) {
//            payment.setPaymentMethod("VNPAY".equalsIgnoreCase(paymentMethod) ? 2 : 1);
//        }
//        try {
//            payment.setPaymentStatus(PaymentStatus.valueOf(paymentStatus));
//        } catch (IllegalArgumentException e) {
//            throw new RuntimeException("Invalid payment status: " + paymentStatus);
//        }
//        paymentRepository.save(payment);
//    }

}