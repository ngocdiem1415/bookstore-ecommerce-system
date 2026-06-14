package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class AdminOrderPaymentRequestDTO {
    private String paymentMethod; // "COD" | "VNPAY"
    private String paymentStatus;
}
