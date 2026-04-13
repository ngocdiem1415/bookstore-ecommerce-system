package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.Cart;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItem;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItemId;

@Repository
public interface CartItemRepository extends JpaRepository<CartItem, CartItemId> {
}
