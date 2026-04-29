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
    private String status;
    private boolean hasReviews;
    private BigDecimal paymentAmount;
    private LocalDateTime orderDate;
    private Date reviewDeadline;
    private List<InvoiceDetailDTO> listInvoiceDetails;
}

