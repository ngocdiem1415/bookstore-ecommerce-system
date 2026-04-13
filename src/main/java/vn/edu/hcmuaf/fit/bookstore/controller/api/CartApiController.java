package vn.edu.hcmuaf.fit.bookstore.controller.api;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.edu.hcmuaf.fit.bookstore.dto.response.CartResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.Cart;
import vn.edu.hcmuaf.fit.bookstore.mapper.CartMapper;
import vn.edu.hcmuaf.fit.bookstore.service.CartService;

@Slf4j
@RestController
@RequestMapping("/api/cart")
@RequiredArgsConstructor
public class CartApiController {

    private final CartService cartService;
    private final CartMapper cartMapper;

    @PostMapping("/items")
    public ResponseEntity<?> addToCart(@RequestParam("id") Integer id,
                                       @RequestParam("quantity") Integer quantity,
                                       HttpServletRequest request,
                                       HttpSession session) {

        User user = (User) session.getAttribute("userSession");
        if (user == null) return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();

        String ip = request.getRemoteAddr();
        String sessionId = session.getId();

        try {
            Cart updatedCart = cartService.addToCart(user, id, quantity, ip, sessionId);
            CartResponseDTO responseDTO = cartMapper.toResponseDTO(updatedCart);
            return ResponseEntity.status(HttpStatus.CREATED).body(responseDTO);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }
    }

    @PatchMapping("/items")
    public ResponseEntity<?> updateQuantity(@RequestParam Integer productKey,
                                            @RequestParam Integer quantity,
                                            HttpSession session) {
        User user = (User) session.getAttribute("userSession");
        if (user == null) return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();

        Cart updatedCart = cartService.updateQuantity(user, productKey, quantity);
        CartResponseDTO responseDTO = cartMapper.toResponseDTO(updatedCart);
        return ResponseEntity.ok(responseDTO);
    }

    @DeleteMapping("/items")
    public ResponseEntity<?> removeProduct(@RequestParam Integer productKey,
                                           HttpSession session) {
        User user = (User) session.getAttribute("userSession");
        if (user == null) return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();

        Cart updatedCart = cartService.removeFromCart(user, productKey);
        CartResponseDTO responseDTO = cartMapper.toResponseDTO(updatedCart);
        return ResponseEntity.ok(responseDTO);
    }
}
