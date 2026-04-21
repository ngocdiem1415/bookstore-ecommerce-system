package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.mapper.InvoiceMapper;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.ReviewRepository;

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
                    return invoiceMapper.toResponse(invoice, hasReview);
                })
                .toList();
    }
}