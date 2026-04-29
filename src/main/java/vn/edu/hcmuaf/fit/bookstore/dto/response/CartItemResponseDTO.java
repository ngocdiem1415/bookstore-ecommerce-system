package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Getter
@Setter
public class CartItemResponseDTO {
    private Integer bookId;
    private String bookTitle;
    private String thumbnail;
    private Integer quantity;
    private BigDecimal originalPrice;
    private BigDecimal salePrice;
    private BigDecimal itemTotalPrice;
    private LocalDateTime addedAt;
}
