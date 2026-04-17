package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.util.List;

@Getter
@Setter
public class CartResponseDTO {
    private Integer cartId;
    private Integer userId;
    private List<CartItemResponseDTO> items;
    private BigDecimal totalPrice;
}

