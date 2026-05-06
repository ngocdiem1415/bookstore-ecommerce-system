package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import vn.edu.hcmuaf.fit.bookstore.entity.Payment;

import java.util.List;

public interface PaymentRepository extends JpaRepository<Payment, Integer> {
    Payment findByInvoice_InvoiceId(Integer invoiceId);

    @Query(value = """
                SELECT COALESCE(SUM(amount), 0)
                FROM payments
                WHERE DATE(payment_date) = CURDATE()
                  AND payment_status = 'Completed'
            """, nativeQuery = true)
    double sumAmountInDay();
}
