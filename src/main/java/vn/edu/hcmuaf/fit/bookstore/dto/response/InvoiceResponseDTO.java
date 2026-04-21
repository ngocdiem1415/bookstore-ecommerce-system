package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.Getter;
import lombok.Setter;
import vn.edu.hcmuaf.fit.bookstore.entity.Invoice;

@Getter
@Setter
public class InvoiceResponseDTO {
    private Integer invoiceId;
    private String recipientName;
    private String status;
    private boolean hasReviews;

}
