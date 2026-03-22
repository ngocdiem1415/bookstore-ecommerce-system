package vn.edu.hcmuaf.fit.bookstore.entity.cart;

import jakarta.persistence.Embeddable;
import lombok.Data;

import java.io.Serializable;

@Embeddable
@Data
public class CartItemId implements Serializable {
    private Integer cartId;
    private Integer bId;
}
