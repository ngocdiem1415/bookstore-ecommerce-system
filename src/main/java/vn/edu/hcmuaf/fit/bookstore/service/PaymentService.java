package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.Cart;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItem;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItemId;
import vn.edu.hcmuaf.fit.bookstore.integration.vnpay.VNPayConfig;
import vn.edu.hcmuaf.fit.bookstore.integration.vnpay.VNPayUtil;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.CartItemRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.CartRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceDetailRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;

import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service
@RequiredArgsConstructor
@Slf4j
public class PaymentService {
    private static final ZoneId VNPAY_ZONE = ZoneId.of("Asia/Ho_Chi_Minh");
    private static final DateTimeFormatter VNPAY_DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyyMMddHHmmss");

    private final InvoiceRepository invoiceRepository;
    private final PaymentRepository paymentRepository;
    private final InvoiceDetailRepository invoiceDetailRepository;
    private final BookRepository bookRepository;
    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final VNPayConfig vnPayConfig;

    public Payment findByInvoiceId(Integer invoiceId) {
        return paymentRepository.findByInvoice_InvoiceId(invoiceId);
    }

    public Payment save(Payment payment) {
        return paymentRepository.save(payment);
    }

    @Transactional(readOnly = true)
    public int getTotalAmountInDay() {
        return (int) Math.round(paymentRepository.sumAmountInDay());
    }

    public String generateVNPayUrl(Integer invoiceId, String remoteAddr) {
        Invoice invoice = invoiceRepository.findById(invoiceId)
                .orElseThrow(() -> new IllegalArgumentException("Invoice not found"));
        Payment payment = paymentRepository.findByInvoice_InvoiceId(invoiceId);
        if (payment == null) {
            throw new IllegalArgumentException("Payment for this invoice not found");
        }
        long amount = payment.getAmount().longValue() * 100;
        try {
            Map<String, String> vnpParams = new HashMap<>();
            vnpParams.put("vnp_Version", "2.1.0");
            vnpParams.put("vnp_Command", "pay");
            vnpParams.put("vnp_TmnCode", vnPayConfig.getTmnCode());
            vnpParams.put("vnp_Amount", String.valueOf(amount));
            vnpParams.put("vnp_CurrCode", "VND");
            vnpParams.put("vnp_TxnRef", String.valueOf(invoiceId));
            vnpParams.put("vnp_OrderInfo", "Thanh toan don hang: " + invoiceId);
            vnpParams.put("vnp_OrderType", "other");
            vnpParams.put("vnp_Locale", "vn");
            vnpParams.put("vnp_ReturnUrl", vnPayConfig.getReturnUrl());
            vnpParams.put("vnp_IpAddr", remoteAddr);

            ZonedDateTime createDate = ZonedDateTime.now(VNPAY_ZONE);
            vnpParams.put("vnp_CreateDate", createDate.format(VNPAY_DATE_FORMATTER));
            vnpParams.put("vnp_ExpireDate", createDate.plusMinutes(15).format(VNPAY_DATE_FORMATTER));

            String hashData = VNPayUtil.buildHashData(vnpParams);
            String query = VNPayUtil.buildQueryString(vnpParams);
            String secureHash = VNPayUtil.hmacSHA512(vnPayConfig.getHashSecret(), hashData);
            log.info(
                    "VNPay create-url invoiceId={}, amount={}, returnUrl={}, createDate={}, expireDate={}, hashData={}, secureHash={}",
                    invoiceId,
                    vnpParams.get("vnp_Amount"),
                    vnPayConfig.getReturnUrl(),
                    vnpParams.get("vnp_CreateDate"),
                    vnpParams.get("vnp_ExpireDate"),
                    hashData,
                    maskHash(secureHash)
            );
            query += "&vnp_SecureHash=" + secureHash;
            return vnPayConfig.getVnpUrl() + "?" + query;
        } catch (Exception e) {
            throw new RuntimeException(
                    "Error generating VNPay URL",
                    e
            );
        }
    }

    @Transactional
    public boolean processVnpayReturn(Map<String, String> fields) {
        Map<String, String> vnpFields = new HashMap<>(fields);
        String secureHash = vnpFields.get("vnp_SecureHash");
        if (secureHash == null || secureHash.isBlank()) {
            log.warn("VNPay return missing secure hash, params={}", safeParams(vnpFields));
            return false;
        }
        String signValue = VNPayUtil.hashAllFields(vnpFields, vnPayConfig.getHashSecret());
        if (!signValue.equals(secureHash)) {
            log.warn(
                    "VNPay return invalid signature txnRef={}, responseCode={}, transactionStatus={}, hashData={}, expectedHash={}, actualHash={}, params={}",
                    vnpFields.get("vnp_TxnRef"),
                    vnpFields.get("vnp_ResponseCode"),
                    vnpFields.get("vnp_TransactionStatus"),
                    VNPayUtil.buildHashData(vnpFields),
                    maskHash(signValue),
                    maskHash(secureHash),
                    safeParams(vnpFields)
            );
            return false;
        }
        Integer invoiceId;
        try {
            invoiceId = Integer.parseInt(vnpFields.get("vnp_TxnRef"));
        } catch (NumberFormatException e) {
            log.warn("VNPay return invalid txnRef={}, params={}", vnpFields.get("vnp_TxnRef"), safeParams(vnpFields));
            return false;
        }
        Invoice invoice = invoiceRepository.findById(invoiceId).orElse(null);
        if (invoice == null) {
            log.warn("VNPay return invoice not found invoiceId={}, params={}", invoiceId, safeParams(vnpFields));
            return false;
        }
        Payment payment = paymentRepository.findByInvoice_InvoiceId(invoiceId);

        if (payment != null && payment.getPaymentStatus() == PaymentStatus.Completed) {
            log.info("VNPay return ignored because payment already completed invoiceId={}", invoiceId);
            return true;
        }
        if (payment != null && payment.getPaymentStatus() == PaymentStatus.Failed) {
            log.info("VNPay return ignored because payment already failed invoiceId={}", invoiceId);
            return false;
        }

        boolean paymentSuccess = "00".equals(vnpFields.get("vnp_ResponseCode"))
                && "00".equals(vnpFields.get("vnp_TransactionStatus"));
        log.info(
                "VNPay return valid signature invoiceId={}, success={}, responseCode={}, transactionStatus={}, bankCode={}, transactionNo={}, amount={}",
                invoiceId,
                paymentSuccess,
                vnpFields.get("vnp_ResponseCode"),
                vnpFields.get("vnp_TransactionStatus"),
                vnpFields.get("vnp_BankCode"),
                vnpFields.get("vnp_TransactionNo"),
                vnpFields.get("vnp_Amount")
        );
        if (paymentSuccess) {
            invoice.setStatus(OrderStatus.Pending);
            if (payment != null) {
                payment.setPaymentStatus(PaymentStatus.Completed);
                paymentRepository.save(payment);
            }
            invoiceRepository.save(invoice);
            removePaidItemsFromCart(invoiceId, invoice);
            return true;
        }
        invoice.setStatus(OrderStatus.Cancelled);
        if (payment != null) {
            payment.setPaymentStatus(PaymentStatus.Failed);
            paymentRepository.save(payment);
        }
        invoiceRepository.save(invoice);
        restoreInventory(invoiceId);
        return false;
    }

    private String maskHash(String hash) {
        if (hash == null || hash.length() <= 12) {
            return hash;
        }
        return hash.substring(0, 6) + "..." + hash.substring(hash.length() - 6);
    }

    private Map<String, String> safeParams(Map<String, String> params) {
        Map<String, String> safe = new HashMap<>(params);
        if (safe.containsKey("vnp_SecureHash")) {
            safe.put("vnp_SecureHash", maskHash(safe.get("vnp_SecureHash")));
        }
        return safe;
    }

    private void restoreInventory(Integer invoiceId) {
        List<InvoiceDetail> details = invoiceDetailRepository.findByInvoice_InvoiceId(invoiceId);
        for (InvoiceDetail detail : details) {
            Book book = detail.getBook();
            book.setStockQuantity(book.getStockQuantity() + detail.getQuantity());
            int sold = book.getSoldQuantity() == null ? 0 : book.getSoldQuantity();
            book.setSoldQuantity(Math.max(0, sold - detail.getQuantity()));
            bookRepository.save(book);
        }
    }

    private void removePaidItemsFromCart(Integer invoiceId, Invoice invoice) {
        Optional<Cart> optionalCart = cartRepository.findByUser(invoice.getUser());
        if (optionalCart.isEmpty()) {
            return;
        }

        Cart cart = optionalCart.get();
        List<InvoiceDetail> details = invoiceDetailRepository.findByInvoice_InvoiceId(invoiceId);
        for (InvoiceDetail detail : details) {
            Integer bookId = detail.getBook().getBId();
            CartItemId cartItemId = new CartItemId(cart.getCartId(), bookId);
            Optional<CartItem> optionalItem = cartItemRepository.findById(cartItemId);
            if (optionalItem.isEmpty()) {
                continue;
            }

            CartItem item = optionalItem.get();
            int remainingQuantity = item.getQuantity() - detail.getQuantity();
            if (remainingQuantity > 0) {
                item.setQuantity(remainingQuantity);
                cartItemRepository.save(item);
            } else {
                cart.getItems().remove(item);
                cartItemRepository.delete(item);
            }
        }
        cartRepository.save(cart);
    }
}
