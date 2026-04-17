package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tools.jackson.core.JacksonException;
import tools.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.Cart;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItem;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItemId;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.CartItemRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.CartRepository;

import java.time.LocalDateTime;

@Service
@RequiredArgsConstructor
public class CartService {
    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final BookRepository bookRepository;
    private final LogService logService;
    private final BookService bookService;
    private final ObjectMapper objectMapper;

    @Transactional
    public Cart getCartByUser(User user) {
        Cart cart = cartRepository.findByUser(user).orElseGet(() -> {
            Cart newCart = new Cart();
            newCart.setUser(user);
            return cartRepository.save(newCart);
        });

        if (cart.getItems() != null && !cart.getItems().isEmpty()) {
            cart.getItems().forEach(item -> {
                if (item.getBook() != null) {
                    bookService.mapOtherBean(item.getBook());
                }
            });
        }

        return cart;
    }

    @Transactional
    public Cart addToCart(User user, Integer bookId, Integer quantity, String ip, String sessionId) {
        Cart cart = getOrCreateCart(user);
        CartItemId itemId = new CartItemId(cart.getCartId(), bookId);

        // Lưu lại trạng thái trước khi thay đổi để ghi Log
        String dataBefore = "Cart ID: " + cart.getCartId() + ", Total Items: " +
                (cart.getItems() != null ? cart.getItems().size() : 0);

        CartItem item = cartItemRepository.findById(itemId).orElse(new CartItem());
        if (item.getId() == null) {
            Book book = bookRepository.findById(bookId).orElseThrow();
            book = bookService.mapOtherBean(book);
            item.setId(itemId);
            item.setCart(cart);
            item.setBook(book);
            item.setQuantity(quantity);
            item.setAddedAt(LocalDateTime.now());
        } else {
            item.setQuantity(item.getQuantity() + quantity);
        }

        cartItemRepository.save(item);
        Cart updatedCart = cartRepository.findById(cart.getCartId()).orElseThrow();
        // Ghi Log
        // Ghi Log
        String dataAfter = "Cart ID: " + updatedCart.getCartId() + ", Total Items: " +
                (updatedCart.getItems() != null ? updatedCart.getItems().size() : 0);
        Log log = new Log(user.getUid(), sessionId, ip, LogLevel.INFO, "cart", "ADD_BOOK_IN_CART",
                false, dataBefore, dataAfter);
        logService.insert(log);

        return updatedCart;
    }

    @Transactional
    public Cart updateQuantity(User user, Integer bookId, Integer change) {
        Cart cart = getOrCreateCart(user);
        CartItemId itemId = new CartItemId(cart.getCartId(), bookId);

        cartItemRepository.findById(itemId).ifPresent(item -> {
            int newQty = item.getQuantity() + change;
            if (newQty > 0) {
                item.setQuantity(newQty);
                cartItemRepository.save(item);
            } else {
                cartItemRepository.delete(item);
            }
        });
        // Buộc Hibernate refresh lại collection items trong Cart
        return cartRepository.findById(cart.getCartId()).orElseThrow();
    }

    @Transactional
    public Cart removeFromCart(User user, Integer bookId) {
        Cart cart = getOrCreateCart(user);
        CartItemId itemId = new CartItemId(cart.getCartId(), bookId);
        cartItemRepository.deleteById(itemId);

        return cartRepository.findById(cart.getCartId()).orElseThrow();
    }

    private Cart getOrCreateCart(User user) {
        return cartRepository.findByUser(user).orElseGet(() -> {
            Cart newCart = new Cart();
            newCart.setUser(user);
            return cartRepository.save(newCart);
        });
    }
}
