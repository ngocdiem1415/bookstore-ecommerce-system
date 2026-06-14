package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class BookFilterResponseDTO {
    private int bId;
    private String title;
    private String thumbnail;
    private BigDecimal originalPrice;
    private BigDecimal salePrice;
    private int promotionId;
    private double promotion;
    private double rating;
}
