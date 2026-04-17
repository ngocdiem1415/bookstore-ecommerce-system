package vn.edu.hcmuaf.fit.bookstore.controller.api;

import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import vn.edu.hcmuaf.fit.bookstore.dto.response.PaymentUrlResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.service.PaymentService;

import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/api/payment")
@RequiredArgsConstructor
public class PaymentApiController {

    private final PaymentService paymentService;

    @GetMapping("/vnpay/create-url")
    public ResponseEntity<?> createPaymentUrl(@RequestParam("invoiceId") Integer invoiceId,
                                              HttpServletRequest request) {
        try {
            String paymentUrl = paymentService.generateVNPayUrl(invoiceId, request.getRemoteAddr());
            return ResponseEntity.ok(PaymentUrlResponseDTO
                    .builder()
                    .url(paymentUrl)
                    .build());
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest()
                    .body(Map.of("error", e.getMessage()));
        } catch (Exception e) {
            log.error("Error generating VNPay URL", e);
            return ResponseEntity.internalServerError()
                    .body(Map.of("error", "Error generating payment url"));
        }
    }
}
