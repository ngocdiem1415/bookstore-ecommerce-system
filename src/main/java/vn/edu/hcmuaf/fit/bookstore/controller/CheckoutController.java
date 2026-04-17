package vn.edu.hcmuaf.fit.bookstore.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import vn.edu.hcmuaf.fit.bookstore.service.CartService;

@Controller
@RequiredArgsConstructor
@RequestMapping("/checkout")
public class Checkout {
    private CartService cartService;

    @GetMapping
    private String
}
