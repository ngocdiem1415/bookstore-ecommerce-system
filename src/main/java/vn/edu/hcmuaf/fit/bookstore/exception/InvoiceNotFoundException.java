package vn.edu.hcmuaf.fit.bookstore.exception;

public class InvoiceNotFoundException extends RuntimeException {
    public InvoiceNotFoundException(int invoiceId) {
        super("Invoice " + invoiceId + " không tồn tại");
    }
}
