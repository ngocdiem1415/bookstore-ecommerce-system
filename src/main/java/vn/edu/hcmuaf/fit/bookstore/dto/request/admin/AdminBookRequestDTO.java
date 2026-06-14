package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;
import org.springframework.web.multipart.MultipartFile;

import java.math.BigDecimal;
import java.util.List;

/**
 * AdminBookRequestDTO — bọc toàn bộ input từ form thêm/sửa sản phẩm.
 * Dùng ở:
 *  POST /api/admin/products  (multipart/form-data)
 *  POST /api/admin/products/{id}  (multipart/form-data)
 */
@Getter
@Setter
public class AdminBookRequestDTO {
    private String title;
    private String author;
    private Integer publishYear;
    private String dimensions;
    private BigDecimal weight;
    private Integer pageCount;
    private String format;
    private BigDecimal originalPrice;
    private String description;
    private Integer status = 1;
    private Integer categoryId;
    private Integer publisherId;
    private Integer promotionId; // null = không áp dụng CTKM
    private Integer quantity;
    private MultipartFile thumbnail;
    private List<MultipartFile> images;
}
