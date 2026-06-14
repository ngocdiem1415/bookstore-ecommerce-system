package vn.edu.hcmuaf.fit.bookstore.controller;

import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.edu.hcmuaf.fit.bookstore.service.PaymentService;

import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;

@Controller
@RequiredArgsConstructor
public class VnpayReturnController {

    private final PaymentService paymentService;

    @GetMapping("/vnpay_return")
    public String vnpayReturn(HttpServletRequest request, RedirectAttributes redirectAttributes) {
        Map<String, String> fields = new HashMap<>();
        for (Enumeration<String> params = request.getParameterNames(); params.hasMoreElements();) {
            String fieldName = params.nextElement();
            String fieldValue = request.getParameter(fieldName);
            if ((fieldValue != null) && (fieldValue.length() > 0)) {
                fields.put(fieldName, fieldValue);
            }
        }
        boolean success = paymentService.processVnpayReturn(fields);
        if (success) {
            redirectAttributes.addAttribute("paymentStatus", "success");
        } else {
            redirectAttributes.addAttribute("paymentStatus", "failed");
        }
        return "redirect:/invoice";
    }
}
