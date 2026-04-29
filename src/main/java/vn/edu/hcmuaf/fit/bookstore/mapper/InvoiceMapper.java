package vn.edu.hcmuaf.fit.bookstore.mapper;


import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceDetailDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.Invoice;
import vn.edu.hcmuaf.fit.bookstore.entity.InvoiceDetail;
import vn.edu.hcmuaf.fit.bookstore.entity.Payment;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class InvoiceMapper {
    private final PaymentRepository paymentRepository;

    public InvoiceResponseDTO toResponseDTO(Invoice invoice, boolean hasReviews) {
        if (invoice == null) return null;

        BigDecimal paymentAmount = BigDecimal.ZERO;
        Payment payment = paymentRepository.findByInvoice_InvoiceId(invoice.getInvoiceId());
        if (payment != null) {
            paymentAmount = payment.getAmount();
        }

        List<InvoiceDetailDTO> detailDTOs = new ArrayList<>();
        if (invoice.getInvoiceDetails() != null) {
            detailDTOs = invoice.getInvoiceDetails().stream().map(this::toDetailDTO).collect(Collectors.toList());
        }

        // Tính reviewDeadline: orderDate + 15 ngày
        Date reviewDeadline = null;
        if (invoice.getOrderDate() != null) {
            LocalDateTime deadlineLdt = invoice.getOrderDate().plusDays(15);
            reviewDeadline = Date.from(deadlineLdt.atZone(ZoneId.systemDefault()).toInstant());
        }

        return InvoiceResponseDTO.builder()
                .invoiceId(invoice.getInvoiceId())
                .recipientName(invoice.getRecipientName())
                .status(invoice.getStatus() != null ? invoice.getStatus().name() : null)
                .hasReviews(hasReviews)
                .paymentAmount(paymentAmount)
                .orderDate(invoice.getOrderDate())
                .reviewDeadline(reviewDeadline)
                .listInvoiceDetails(detailDTOs)
                .build();
    }

    private InvoiceDetailDTO toDetailDTO(InvoiceDetail detail) {
        if (detail == null) return null;

        String thumbnail = "/img/default.png";
        String title = "";
        Integer bId = null;

        if (detail.getBook() != null) {
            title = detail.getBook().getTitle();
            bId = detail.getBook().getBId();
            if (detail.getBook().getThumbnail() != null && detail.getBook().getThumbnail().getSourceImg() != null) {
                thumbnail = detail.getBook().getThumbnail().getSourceImg();
            } else if (detail.getBook().getImages().get(0) != null && detail.getBook().getImages().get(0).getSourceImg() != null) {
                thumbnail = detail.getBook().getImages().get(0).getSourceImg();
            }
        }

        return InvoiceDetailDTO.builder()
                .bookId(bId)
                .bookTitle(title)
                .quantity(detail.getQuantity())
                .unitPrice(detail.getUnitPrice())
                .thumbnail(thumbnail)
                .build();
    }
}
