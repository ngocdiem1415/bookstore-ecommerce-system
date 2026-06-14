package vn.edu.hcmuaf.fit.bookstore.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.service.InvoiceService;

@Controller
@RequestMapping("/invoice")
@RequiredArgsConstructor
public class InvoiceDetailController {
    private final InvoiceService invoiceService;

    @GetMapping("/{id}")
    public String detail(
            @PathVariable Integer id,
            HttpSession session,
            Model model) {
        User user = (User) session.getAttribute("userSession");

        if (user == null) {
            return "redirect:/login";
        }
        InvoiceResponseDTO invoice = invoiceService.getInvoiceDetail(
                user.getUid(),
                id);
        if (invoice == null) {
            return "purchaseOrder";
        }
        model.addAttribute("invoice", invoice);
        return "purchaseOrderDetail";
    }
}
