package vn.edu.hcmuaf.fit.bookstore.controller.api;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vn.edu.hcmuaf.fit.bookstore.dto.request.CheckoutProcessRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.request.PrepareCheckoutRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceDetailRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;
import vn.edu.hcmuaf.fit.bookstore.service.CartService;
import vn.edu.hcmuaf.fit.bookstore.service.CheckoutService;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Slf4j
@RestController
@RequestMapping("/api/checkout")
@RequiredArgsConstructor
public class CheckoutApiController {
    private final CartService cartService;
    private final InvoiceRepository invoiceRepository;
    private final InvoiceDetailRepository invoiceDetailRepository;
    private final PaymentRepository paymentRepository;
    private final CheckoutService checkoutService;


    @PostMapping("/prepare")
    public ResponseEntity<?> prepareCheckout(@RequestBody PrepareCheckoutRequestDTO request, HttpSession session) {
        if (request.getSelectedVariants() == null || request.getSelectedVariants().isEmpty()) {
            return ResponseEntity.badRequest().body(Map.of("error", "Không có sản phẩm để thanh toán"));
        }
        session.setAttribute("selectedVariants", request.getSelectedVariants());
        return ResponseEntity.ok().build();
    }

    @PostMapping("/process")
    public ResponseEntity<?> processCheckout(@RequestBody CheckoutProcessRequestDTO request, HttpSession session) {
        User user = (User) session.getAttribute("userSession");
        if (user == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("error", "Chưa đăng nhập"));
        }

        List<Integer> selectedVariants = (List<Integer>) session.getAttribute("selectedVariants");
        if (selectedVariants == null || selectedVariants.isEmpty()) {
            return ResponseEntity.badRequest()
                    .body(Map.of("error", "Không có sản phẩm để thanh toán"));
        }

        try {
            Integer invoiceId = checkoutService.processCheckout(user, selectedVariants, request);
            session.removeAttribute("selectedVariants");
            return ResponseEntity.ok(Map.of("invoiceId", invoiceId));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest()
                    .body(Map.of("error", e.getMessage()));
        } catch (Exception e) {
            log.error("Error processing checkout", e);
            return ResponseEntity.internalServerError()
                    .body(Map.of("error", "Đã xảy ra lỗi khi tạo đơn hàng"));
        }
    }
}
