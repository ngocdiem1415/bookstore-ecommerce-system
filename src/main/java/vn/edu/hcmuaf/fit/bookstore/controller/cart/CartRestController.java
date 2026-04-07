package vn.edu.hcmuaf.fit.bookstore.controller.cart;

import jakarta.servlet.http.HttpSession;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.entity.User;

@Controller
@RequestMapping("/cart")
public class CartRestController {

//    @GetMapping("/update-quantity")
//    @ResponseBody
//    public ResponseEntity<?> updateQuantity(@RequestParam Integer productKey,
//                                            @RequestParam Integer quantity,
//                                            HttpSession session) {
//        User user = (User) session.getAttribute("userSession");
//        if (user == null) return ResponseEntity.status(401).build();
//
//        cartService.updateQuantity(user, productKey, quantity);
//        return ResponseEntity.ok().build();
//    }
//
//    @GetMapping("/remove-book-in-cart")
//    @ResponseBody
//    public ResponseEntity<?> removeProduct(@RequestParam Integer productKey,
//                                           HttpSession session) {
//        User user = (User) session.getAttribute("userSession");
//        if (user == null) return ResponseEntity.status(401).build();
//
//        cartService.removeFromCart(user, productKey);
//        Log log = new Log(
//                user.getUid(),
//                session.getId(),
//                ip,
//                LogLevel.INFO,
//                "cart",
//                "REMOVE_BOOK_IN_CART",
//                false,
//                dataBefore,
//                dataAfter
//        );
//        logService.insert(log);
//        return ResponseEntity.ok().build();
//    }
//
//    @PostMapping("/process-checkout")
//    public String processCheckout(@RequestParam("selectedVariants") String selectedIds,
//                                  HttpSession session) {
//        // selectedIds sẽ là chuỗi "bId1,bId2..." gửi từ JavaScript
//        session.setAttribute("checkoutItems", selectedIds);
//        return "redirect:/checkout"; // Chuyển sang trang thanh toán
//    }

}
