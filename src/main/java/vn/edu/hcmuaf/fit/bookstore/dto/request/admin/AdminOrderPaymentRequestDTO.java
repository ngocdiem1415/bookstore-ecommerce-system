package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

/** PATCH /api/admin/orders/{id}/payment — body: {"paymentMethod": "VNPAY", "paymentStatus": "Success"} */
@Getter
@Setter
public class AdminOrderPaymentRequestDTO {
    private String paymentMethod; // "COD" | "VNPAY"
    private String paymentStatus; // "Pending" | "Success" | "Failed" | "Refunded"
}
