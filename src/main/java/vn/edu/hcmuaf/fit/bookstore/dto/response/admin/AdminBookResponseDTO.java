package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

/**
 * AdminBookResponseDTO — dữ liệu sách trả về cho admin table.
 */
@Getter
@Setter
public class AdminBookResponseDTO {
    private Integer bId;
    private String title;
    private String author;
    private BigDecimal originalPrice;
    private BigDecimal salePrice;
    private String categoryName;
    private String publisherName;
    private String promotionName;
    private double discountPercent;
    private String thumbnail;
    private Integer status;
    private Integer stockQuantity;
    private Integer soldQuantity;
}
