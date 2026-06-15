package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.integration.vnpay.VNPayConfig;
import vn.edu.hcmuaf.fit.bookstore.integration.vnpay.VNPayUtil;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceDetailRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;

@Service
@RequiredArgsConstructor
public class PaymentService {

    private final InvoiceRepository invoiceRepository;
    private final PaymentRepository paymentRepository;
    private final InvoiceDetailRepository invoiceDetailRepository;
    private final BookRepository bookRepository;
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
            SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
            Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone("GMT+7"));
            vnpParams.put("vnp_CreateDate", formatter.format(calendar.getTime()));
            calendar.add(Calendar.MINUTE, 15);
            vnpParams.put("vnp_ExpireDate", formatter.format(calendar.getTime()));
            List<String> fieldNames = new ArrayList<>(vnpParams.keySet());
            Collections.sort(fieldNames);
            StringBuilder hashData = new StringBuilder();
            StringBuilder query = new StringBuilder();
            Iterator<String> iterator = fieldNames.iterator();
            while (iterator.hasNext()) {
                String fieldName = iterator.next();
                String fieldValue = vnpParams.get(fieldName);
                if (fieldValue != null
                        && !fieldValue.isEmpty()) {
                    hashData.append(fieldName)
                            .append("=")
                            .append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII));
                    query.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII))
                            .append("=")
                            .append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII));
                    if (iterator.hasNext()) {
                        hashData.append("&");
                        query.append("&");
                    }
                }
            }   
            String secureHash = VNPayUtil.hmacSHA512(vnPayConfig.getHashSecret(), hashData.toString());
            query.append("&vnp_SecureHash=")
                    .append(secureHash);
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
        String secureHash = fields.get("vnp_SecureHash");
        fields.remove("vnp_SecureHash");
        fields.remove("vnp_SecureHashType");
        String signValue = VNPayUtil.hashAllFields(fields, vnPayConfig.getHashSecret());
        if (!signValue.equals(secureHash)) {
            return false;
        }
        Integer invoiceId = Integer.parseInt(fields.get("vnp_TxnRef"));
        Invoice invoice = invoiceRepository.findById(invoiceId).orElse(null);
        if (invoice == null) {
            return false;
        }
        Payment payment = paymentRepository.findByInvoice_InvoiceId(invoiceId);
        if ("00".equals(
                fields.get("vnp_TransactionStatus"))) {
            invoice.setStatus(OrderStatus.Shipping);
            if (payment != null) {
                payment.setPaymentStatus(PaymentStatus.Completed);
                paymentRepository.save(payment);
            }
            invoiceRepository.save(invoice);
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
}
