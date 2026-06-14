package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.Getter;
import lombok.Setter;
import vn.edu.hcmuaf.fit.bookstore.entity.PaymentStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * AdminOrderResponseDTO — dữ liệu đơn hàng trả về cho admin table.
 */
@Getter
@Setter
public class AdminOrderResponseDTO {
    private Integer invoiceId;
    private String recipientName;
    private String recipientPhone;
    private String address;
    private LocalDateTime orderDate;
    private String status;
    private BigDecimal shippingFee;
    private BigDecimal totalAmount;
    private String paymentMethod;   // "COD" hoặc "VNPAY"
    private PaymentStatus paymentStatus;
    private Integer userId;
    private String username;
    private String note;
    private java.util.List<AdminOrderItemResponeDTO> items;
}
