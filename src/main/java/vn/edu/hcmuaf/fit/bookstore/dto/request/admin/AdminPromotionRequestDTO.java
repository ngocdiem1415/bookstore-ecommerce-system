package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

/**
 * AdminPromotionRequestDTO — input tạo/sửa chương trình khuyến mãi.
 * REST: POST/PUT /api/admin/discounts
 * Body JSON:
 * {
 *   "promotionName": "Giảm hè 2024",
 *   "discountValue": 30,
 *   "startDate": "2024-06-01",
 *   "endDate": "2024-08-31"
 * }
 *
 * discountValue: phần trăm (30 = 30%). AdminMapper sẽ chia 100 khi convert sang entity.
 */
@Getter
@Setter
public class AdminPromotionRequestDTO {
    private String promotionName;
    private double discountValue; // % (VD: 30 = 30%)
    private String startDate;    // "yyyy-MM-dd"
    private String endDate;      // "yyyy-MM-dd"
}
