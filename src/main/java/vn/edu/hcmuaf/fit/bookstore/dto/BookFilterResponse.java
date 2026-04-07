package vn.edu.hcmuaf.fit.bookstore.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class BookFilterResponse {
    private int bId;
    private String title;
    private String thumbnail;
    private BigDecimal originalPrice;
    private BigDecimal salePrice;
    private int promotionId;
    private double promotion;
    private double rating;
}
