package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.integration.vnpay.VNPayConfig;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceDetailRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;

import static java.util.Arrays.stream;

@Service
@RequiredArgsConstructor
public class PaymentService {

    private final InvoiceRepository invoiceRepository;
    private final PaymentRepository paymentRepository;
    private final InvoiceDetailRepository invoiceDetailRepository;
    private final BookRepository bookRepository;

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
            Map<String, String> vnp_Params = new HashMap<>();
            vnp_Params.put("vnp_Version", "2.1.0");
            vnp_Params.put("vnp_Command", "pay");
            vnp_Params.put("vnp_TmnCode", VNPayConfig.vnp_TmnCode);
            vnp_Params.put("vnp_Amount", String.valueOf(amount));
            vnp_Params.put("vnp_CurrCode", "VND");
            vnp_Params.put("vnp_TxnRef", String.valueOf(invoiceId));
            vnp_Params.put("vnp_OrderInfo", "Thanh toan don hang: " + invoiceId);
            vnp_Params.put("vnp_OrderType", "other");
            vnp_Params.put("vnp_Locale", "vn");
            vnp_Params.put("vnp_ReturnUrl", VNPayConfig.vnp_ReturnUrl);
            vnp_Params.put("vnp_IpAddr", remoteAddr);

            SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
            Calendar cld = Calendar.getInstance(TimeZone.getTimeZone("Etc/GMT+7"));
            vnp_Params.put("vnp_CreateDate", formatter.format(cld.getTime()));
            cld.add(Calendar.MINUTE, 15);
            vnp_Params.put("vnp_ExpireDate", formatter.format(cld.getTime()));

            List<String> fieldNames = new ArrayList<>(vnp_Params.keySet());
            Collections.sort(fieldNames);
            StringBuilder hashData = new StringBuilder();
            StringBuilder query = new StringBuilder();
            for (int i = 0; i < fieldNames.size(); i++) {
                String fieldName = fieldNames.get(i);
                String fieldValue = vnp_Params.get(fieldName);
                if (fieldValue != null && !fieldValue.isEmpty()) {
                    hashData.append(fieldName).append('=').append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII));
                    query.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII)).append('=')
                            .append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII));
                    if (i < fieldNames.size() - 1) {
                        hashData.append('&');
                        query.append('&');
                    }
                }
            }

            String vnp_SecureHash = VNPayConfig.hmacSHA512(VNPayConfig.secretKey, hashData.toString());
            query.append("&vnp_SecureHash=").append(vnp_SecureHash);

            return VNPayConfig.vnp_PayUrl + "?" + query.toString();
        } catch (Exception e) {
            throw new RuntimeException("Error generating VNPay URL", e);
        }
    }

    @Transactional
    public boolean processVnpayReturn(Map<String, String> fields) {
        String vnp_SecureHash = fields.get("vnp_SecureHash");
        if (fields.containsKey("vnp_SecureHashType")) {
            fields.remove("vnp_SecureHashType");
        }
        if (fields.containsKey("vnp_SecureHash")) {
            fields.remove("vnp_SecureHash");
        }

        String signValue = VNPayConfig.hashAllFields(fields);
        int invoiceId = Integer.parseInt(fields.get("vnp_TxnRef"));
        Invoice invoice = invoiceRepository.findById(invoiceId).orElse(null);

        if (invoice != null) {
            Payment payment = paymentRepository.findByInvoice_InvoiceId(invoiceId);

            if (signValue.equals(vnp_SecureHash)) {
                if ("00".equals(fields.get("vnp_TransactionStatus"))) {
                    invoice.setStatus(OrderStatus.Shipping);
                    if (payment != null) {
                        payment.setPaymentStatus(PaymentStatus.Completed);
                        paymentRepository.save(payment);
                    }
                    invoiceRepository.save(invoice);
                    return true;
                } else {
                    invoice.setStatus(OrderStatus.Cancelled);
                    if (payment != null) {
                        payment.setPaymentStatus(PaymentStatus.Failed);
                        paymentRepository.save(payment);
                    }
                    invoiceRepository.save(invoice);

                    // Hoàn lại tiền vào kho
                    List<InvoiceDetail> details = invoiceDetailRepository.findByInvoice_InvoiceId(invoiceId);
                    for (InvoiceDetail detail : details) {
                        Book book = detail.getBook();
                        book.setStockQuantity(book.getStockQuantity() + detail.getQuantity());
                        book.setSoldQuantity(Math.max(0, (book.getSoldQuantity() == null ? 0 : book.getSoldQuantity()) - detail.getQuantity()));
                        bookRepository.save(book);
                    }
                    return false;
                }
            } else {
                // hash error
            }
        }
        return false;
    }
}
