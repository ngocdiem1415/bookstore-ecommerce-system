package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class InvoiceResponseDTO {
    private Integer invoiceId;

    private String recipientName;
    private String recipientPhone;
    private String address;

    private String status;

    private boolean hasReviews;

    private BigDecimal paymentAmount;
    private BigDecimal shippingFee;

    private LocalDateTime orderDate;
    private LocalDateTime completionDate;
    private LocalDateTime reviewDeadline;

    private PaymentDTO payment;

    private List<InvoiceDetailDTO> listInvoiceDetails;

    public BigDecimal getTotalItemAmount() {
        if (listInvoiceDetails == null) return BigDecimal.ZERO;
        return listInvoiceDetails.stream()
                .map(d -> {
                    BigDecimal price = d.getUnitPrice() != null ? d.getUnitPrice() : BigDecimal.ZERO;
                    int qty = d.getQuantity() != null ? d.getQuantity() : 0;
                    return price.multiply(BigDecimal.valueOf(qty));
                })
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
}

