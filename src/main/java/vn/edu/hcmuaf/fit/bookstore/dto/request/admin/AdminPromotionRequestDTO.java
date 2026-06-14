package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

/**
 * AdminPromotionRequestDTO — input tạo/sửa chương trình khuyến mãi.
 */
@Getter
@Setter
public class AdminPromotionRequestDTO {
    private String promotionName;
    private double discountValue; //(VD: 30 = 0.3)
    private String startDate;
    private String endDate;
}
