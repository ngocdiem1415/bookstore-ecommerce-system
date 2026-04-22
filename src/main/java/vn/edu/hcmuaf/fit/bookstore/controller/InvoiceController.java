package vn.edu.hcmuaf.fit.bookstore.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.Invoice;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.service.InvoiceService;
import vn.edu.hcmuaf.fit.bookstore.service.ReviewService;

import java.util.List;

@Controller
@RequestMapping("/invoice")
@RequiredArgsConstructor
public class InvoiceController {
    private final InvoiceService invoiceService;
    private final ReviewService reviewService;

    @GetMapping
    public String listInvoices(
            @RequestParam(value = "paymentStatus", required = false) String paymentStatus,
            HttpSession session,
            Model model) {
        User user = (User) session.getAttribute("userSession");
        if (user == null) return "redirect:/login";
        List<InvoiceResponseDTO> invoices = invoiceService.getInvoicesWithReview(user.getUid());
        model.addAttribute("invoices", invoices);
        if (paymentStatus != null) {
            model.addAttribute("paymentStatus", paymentStatus);
        }
        return "purchaseOrder";
    }
}
