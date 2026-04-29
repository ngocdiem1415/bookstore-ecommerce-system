package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.edu.hcmuaf.fit.bookstore.entity.InvoiceDetail;
import vn.edu.hcmuaf.fit.bookstore.entity.InvoiceDetailId;

import java.util.List;

public interface InvoiceDetailRepository extends JpaRepository<InvoiceDetail, InvoiceDetailId> {
    List<InvoiceDetail> findByInvoice_InvoiceId(Integer invoiceId);

}
