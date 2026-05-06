package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;
import org.springframework.web.multipart.MultipartFile;

import java.math.BigDecimal;
import java.util.List;

/**
 * AdminBookRequestDTO — bọc toàn bộ input từ form thêm/sửa sản phẩm.
 *
 * Tại sao dùng DTO thay vì @RequestParam rời rạc?
 *  - Tập trung validate tại 1 chỗ (dùng @Valid + @NotBlank...)
 *  - Controller gọn hơn — không cần 15+ @RequestParam
 *  - Dễ unit test (tạo object, set field, assert)
 *  - Bảo vệ: không bao giờ bind thẳng vào Book entity (tránh mass assignment)
 *
 * Dùng ở:
 *  POST /api/admin/products  (multipart/form-data)
 *  PUT  /api/admin/products/{id}  (multipart/form-data)
 */
@Getter
@Setter
public class AdminBookRequestDTO {

    // Thông tin cơ bản
    private String title;
    private String author;
    private Integer publishYear;
    private String dimensions;
    private BigDecimal weight;
    private Integer pageCount;
    private String format;
    private BigDecimal originalPrice;
    private String description;
    private Integer status = 1; // 1=active mặc định

    // Quan hệ
    private Integer categoryId;
    private Integer publisherId;
    private Integer promotionId; // null = không áp dụng CTKM

    // File upload (không serialize JSON — chỉ dùng multipart/form-data)
    private MultipartFile thumbnail;
    private List<MultipartFile> images;
}
