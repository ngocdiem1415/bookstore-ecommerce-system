package vn.edu.hcmuaf.fit.bookstore.controller.api;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.Invoice;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.service.InvoiceService;
import vn.edu.hcmuaf.fit.bookstore.service.ReviewService;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/invoices")
@RequiredArgsConstructor
public class InvoiceApiController {

    private final InvoiceService invoiceService;
    private final ReviewService reviewService;

    @GetMapping
    public List<InvoiceResponseDTO> getInvoices(HttpSession session) {
        User user = (User) session.getAttribute("userSession");
        return invoiceService.getInvoicesWithReview(user.getUid());
    }

    @GetMapping("/{id}")
    public InvoiceResponseDTO getDetail(@PathVariable int id, HttpSession session) {
        User user = (User) session.getAttribute("userSession");
        if (user == null) {
            throw new RuntimeException("Unauthorized");
        }
        return invoiceService.getInvoiceDetail(user.getUid(), id);
    }

    @GetMapping("/status")
    public List<InvoiceResponseDTO> filterByStatus(
            @RequestParam int userId,
            @RequestParam String status) {
        return invoiceService.findByStatus(userId, status);
    }

    @GetMapping("/search")
    public List<InvoiceResponseDTO> search(
            @RequestParam int userId,
            @RequestParam String keyword) {
        return invoiceService.searchInvoices(userId, keyword);
    }

    @PostMapping("/{id}/cancel")
    public String cancelInvoice(@PathVariable int id) {
        invoiceService.cancelInvoiceById(id);
        return "Cancel success";
    }
}