package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.Builder;
import lombok.Data;
import java.math.BigDecimal;
import java.util.List;

@Data
@Builder
public class CheckoutViewDTO {
    private List<CheckoutItemDTO> items;
    private int totalQuantity;
    private BigDecimal totalPrice;      // tổng tiền hàng (chưa bao gồm ship)
}