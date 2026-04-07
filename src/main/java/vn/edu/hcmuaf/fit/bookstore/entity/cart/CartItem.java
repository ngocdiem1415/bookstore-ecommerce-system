package vn.edu.hcmuaf.fit.bookstore.entity.cart;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;

import java.time.LocalDateTime;

@Entity
@Table(name = "cart_items")
@Getter
@Setter
public class CartItem {
    @EmbeddedId
    private CartItemId id;

    @ManyToOne
    @MapsId("cartId") @JoinColumn(name = "cart_id")
    private Cart cart;

    @ManyToOne @MapsId("bId") @JoinColumn(name = "b_id")
    private Book book;

    private Integer quantity;

    @Column(name = "added_at")
    private LocalDateTime addedAt;
}
