package vn.edu.hcmuaf.fit.bookstore.exception;

public class InvoiceAccessDeniedException extends RuntimeException {
    public InvoiceAccessDeniedException() {
        super("Không có quyền truy cập");
    }
}
