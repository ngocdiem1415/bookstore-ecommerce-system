package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

/**
 * AdminBookResponseDTO — dữ liệu sách trả về cho admin table.
 *
 * Tại sao không trả thẳng Book entity?
 *  - Book entity chứa @OneToMany (images, reviews) → gây N+1 query nếu serialize thẳng
 *  - Có field @Transient không cần thiết cho admin list
 *  - DTO chỉ expose đúng field admin cần: ID, tên, giá, danh mục, trạng thái, ảnh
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
    private double discountPercent; // 30.0 (%) — đã nhân 100 từ entity
    private String thumbnail;       // URL ảnh thumbnail
    private Integer status;
    private Integer stockQuantity;
    private Integer soldQuantity;
}
