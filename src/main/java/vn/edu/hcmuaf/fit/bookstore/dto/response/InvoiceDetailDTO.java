package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class InvoiceDetailDTO {
    private Integer bookId;
    private String bookTitle;
    private Integer quantity;
    private BigDecimal unitPrice;
    private String thumbnail;
    private String sourceImg;
}
