package vn.edu.hcmuaf.fit.bookstore.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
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

    // Hiển thị tất cả hóa đơn
    @GetMapping
    public String listInvoices(
            @RequestParam(value = "paymentStatus", required = false) String paymentStatus,
            @RequestParam(value = "searchKeyword", required = false) String searchKeyword,
            HttpSession session,
            Model model
    ) {

        User user = (User) session.getAttribute("userSession");

        if (user == null) {
            return "redirect:/login";
        }

        List<InvoiceResponseDTO> invoices;
        if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
            invoices = invoiceService.searchInvoices(user.getUid(), searchKeyword.trim());
            model.addAttribute("searchKeyword", searchKeyword.trim());
        } else {
            invoices = invoiceService.getInvoicesWithReview(user.getUid());
        }

        model.addAttribute("invoices", invoices);

        if (paymentStatus != null) {
            model.addAttribute("paymentStatus", paymentStatus);
        }

        return "purchaseOrder";
    }

    @PostMapping("/{id}/cancel")
    public String cancelInvoice(
            @PathVariable Integer id,
            HttpSession session
    ) {
        User user = (User) session.getAttribute("userSession");
        if (user == null) {
            return "redirect:/login";
        }
        invoiceService.cancelInvoiceById(id);
        return "redirect:/invoice";
    }

    // Lọc theo trạng thái
    @GetMapping("/status")
    public String filterByStatus(
            @RequestParam String status,
            HttpSession session,
            Model model
    ) {

        User user = (User) session.getAttribute("userSession");

        if (user == null) {
            return "redirect:/login";
        }

        List<InvoiceResponseDTO> invoices =
                invoiceService.findByStatus(user.getUid(), status);

        model.addAttribute("invoices", invoices);

        return "purchaseOrder";
    }
}