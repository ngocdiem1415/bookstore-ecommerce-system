package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.edu.hcmuaf.fit.bookstore.entity.Invoice;
import vn.edu.hcmuaf.fit.bookstore.entity.User;

import java.util.List;

public interface InvoiceRepository extends JpaRepository<Invoice, Integer> {
    List<Invoice> findByUserOrderByOrderDateDesc(User user);
}
