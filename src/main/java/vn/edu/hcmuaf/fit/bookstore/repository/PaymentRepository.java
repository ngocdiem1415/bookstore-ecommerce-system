package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.edu.hcmuaf.fit.bookstore.entity.Payment;

public interface PaymentRepository extends JpaRepository<Payment, Integer> {
    Payment findByInvoice_InvoiceId(Integer invoiceId);
}
