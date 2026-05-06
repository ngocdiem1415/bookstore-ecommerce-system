package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

/**
 * AdminCategoryRequestDTO — input tạo/sửa danh mục.
 * REST: POST/PUT /api/admin/categories
 * Body JSON: {"categoryName": "Sách kinh tế"}
 */
@Getter
@Setter
public class AdminCategoryRequestDTO {
    private String categoryName;
}
