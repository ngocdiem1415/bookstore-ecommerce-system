package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.Builder;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Setter
@Getter
@Builder
public class CheckoutItemDTO {
    private Integer bookId;
    private String bookTitle;
    private String thumbnailUrl;
    private BigDecimal unitPrice;
    private BigDecimal originalPrice;
    private Integer quantity;
    private Integer promotionId;
    private BigDecimal itemTotal;      // unitPrice x quantity - tính sẵn ở service
}