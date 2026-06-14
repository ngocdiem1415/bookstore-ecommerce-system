package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
public class AdminOrderItemResponeDTO {
    private Integer bId;
    private String title;
    private String thumbnail;
    private BigDecimal originalPrice;
    private Integer quantity;
}
