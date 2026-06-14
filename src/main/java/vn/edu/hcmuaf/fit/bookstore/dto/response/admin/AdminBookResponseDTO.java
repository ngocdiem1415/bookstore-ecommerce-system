package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;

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

    private Integer categoryId;
    private String categoryName;

    private Integer publisherId;
    private String publisherName;

    private Integer promotionId;
    private String promotionName;
    private double discountPercent;

    private Integer publishYear;
    private String dimensions;
    private BigDecimal weight;
    private Integer pageCount;
    private String format;
    private String description;

    private String thumbnail;
    private java.util.List<String> images;
    private Integer status;
    private Integer stockQuantity;
    private Integer soldQuantity;
    private LocalDateTime updatedAt;
}
