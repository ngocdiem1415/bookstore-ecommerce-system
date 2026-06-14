package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PaymentDTO {
    private Integer paymentMethod;
    private String paymentStatus;
    private BigDecimal amount;
    private LocalDateTime paymentDate;
}