package vn.edu.hcmuaf.fit.bookstore.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import vn.edu.hcmuaf.fit.bookstore.dto.response.CheckoutViewDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.service.CheckoutService;

import java.util.List;

@Slf4j
@Controller
@RequiredArgsConstructor
public class CheckoutController {
    private final CheckoutService checkoutService;

    @GetMapping("/checkout")
    public String viewCheckout(HttpSession session, Model model) {
        User user = (User) session.getAttribute("userSession");
        if (user == null) {
            return "redirect:/login";
        }

        List<Integer> selectedVariants = (List<Integer>) session.getAttribute("selectedVariants");
        if (selectedVariants == null || selectedVariants.isEmpty()) {
            return "redirect:/cart";
        }

        try {
            CheckoutViewDTO checkoutView = checkoutService.getCheckoutView(user, selectedVariants);
            model.addAttribute("checkoutView", checkoutView);
            return "checkout";
        } catch (IllegalStateException e) {
            log.warn("Checkout view failed for user {}: {}", user.getUsername(), e.getMessage());
            return "redirect:/cart";
        }
    }

}
