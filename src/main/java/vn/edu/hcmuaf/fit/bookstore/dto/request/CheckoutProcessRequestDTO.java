package vn.edu.hcmuaf.fit.bookstore.dto.request;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CheckoutProcessRequestDTO {
    private String recipientName;
    private String recipientPhone;
    private String address;
    private String paymentMethod;
    private java.math.BigDecimal shippingFee;
}
