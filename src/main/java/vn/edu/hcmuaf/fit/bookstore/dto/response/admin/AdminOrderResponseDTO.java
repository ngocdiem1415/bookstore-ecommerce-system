package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * AdminOrderResponseDTO — dữ liệu đơn hàng trả về cho admin table.
 * Không expose: User.password, User.verificationCode, payment internal detail...
 */
@Getter
@Setter
public class AdminOrderResponseDTO {
    private Integer invoiceId;
    private String recipientName;
    private String recipientPhone;
    private String address;
    private LocalDateTime orderDate;
    private String status;          // Tên trạng thái String (không expose enum raw)
    private BigDecimal shippingFee;
    private BigDecimal totalAmount; // Tổng tiền (tính từ invoiceDetails)
    private String paymentMethod;   // "COD" hoặc "VNPAY"
    private String paymentStatus;   // Trạng thái thanh toán
    // Thông tin khách hàng (tối thiểu — không lộ password, verificationCode)
    private Integer userId;
    private String username;
}
