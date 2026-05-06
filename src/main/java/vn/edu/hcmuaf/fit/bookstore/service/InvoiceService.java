package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.mapper.InvoiceMapper;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;

import java.util.Collections;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class InvoiceService {
    private final InvoiceRepository invoiceRepository;
    private final PaymentRepository paymentRepository;
    private final ReviewService reviewService;
    private final InvoiceMapper invoiceMapper;

    @Transactional(readOnly = true)
    public List<Invoice> findByUser(int uId) {
        return invoiceRepository.findByUId(uId);
    }

    @Transactional(readOnly = true)
    public Invoice findById(int id) {
        Optional<Invoice> invoice = invoiceRepository.findById(id);
        return invoice.orElse(null);
    }

    @Transactional(readOnly = true)
    public List<Invoice> findByStatus(int userId, String status) {
        return invoiceRepository.findByStatus(userId, status);
    }

    @Transactional(readOnly = true)
    public List<Invoice> findByBookTitle(int userId, String title) {
        return invoiceRepository.findByBookTitle(userId, title);
    }

    @Transactional
    public void cancelInvoiceById(int invoiceId) {
        Invoice invoice = findById(invoiceId);

        if (invoice == null) {
            throw new RuntimeException("Invoice not found");
        }

        invoice.setStatus(OrderStatus.Cancelled);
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
        List<Integer> listAllYear =invoiceRepository.getListYear();
        Collections.sort(listAllYear);
        return listAllYear;
    }

    /**
     * Admin: lấy tất cả đơn hàng, mới nhất trước.
     */
    @Transactional(readOnly = true)
    public List<Invoice>  findAllForAdmin() {
        return invoiceRepository.findAllByOrderByOrderDateDesc();
    }

    /**
     * Admin Dashboard: lấy 10 đơn hàng mới nhất.
     */
    @Transactional(readOnly = true)
    public List<Invoice> findRecentOrders() {
        return invoiceRepository.findTop10ByOrderByOrderDateDesc();
    }

    /**
     * Admin: cập nhật trạng thái đơn hàng.
     * REST: PATCH /api/admin/orders/{id}/status — body: {"status": "SHIPPING"}
     *
     * Trạng thái hợp lệ: Pending, Shipping, Completed, Cancelled (theo OrderStatus enum).
     * Frontend gửi String → parse sang enum để tránh giá trị sai.
     */
    @Transactional
    public Invoice updateStatus(Integer id, String status) {
        Invoice invoice = findById(id);
        if (invoice == null) throw new RuntimeException("Invoice not found: " + id);
        try {
            invoice.setStatus(OrderStatus.valueOf(status));
        } catch (IllegalArgumentException e) {
            throw new RuntimeException("Invalid status: " + status);
        }
        return invoiceRepository.save(invoice);
    }

    /**
     * Admin: cập nhật thanh toán đơn hàng.
     * REST: PATCH /api/admin/orders/{id}/payment
     * body: {"paymentMethod": "VNPAY", "paymentStatus": "Success"}
     *
     * Payment.paymentMethod là Integer: 1=COD, 2=VNPAY.
     * Payment.paymentStatus là enum PaymentStatus.
     */
    @Transactional
    public void updatePayment(Integer orderId, String paymentMethod, String paymentStatus) {
        Payment payment = paymentRepository.findByInvoice_InvoiceId(orderId);
        if (payment == null) throw new RuntimeException("Payment not found for order: " + orderId);

        // Map String → Integer cho paymentMethod
        if (paymentMethod != null) {
            payment.setPaymentMethod("VNPAY".equalsIgnoreCase(paymentMethod) ? 2 : 1);
        }
        try {
            payment.setPaymentStatus(PaymentStatus.valueOf(paymentStatus));
        } catch (IllegalArgumentException e) {
            throw new RuntimeException("Invalid payment status: " + paymentStatus);
        }
        paymentRepository.save(payment);
    }

}