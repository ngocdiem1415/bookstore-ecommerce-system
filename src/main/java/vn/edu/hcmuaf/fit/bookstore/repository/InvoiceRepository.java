package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import vn.edu.hcmuaf.fit.bookstore.entity.Invoice;

import java.util.List;

public interface InvoiceRepository extends JpaRepository<Invoice, Integer> {

    @Query(value = "select * from invoices where uid = :id order by order_date desc", nativeQuery = true)
    List<Invoice> findByUId(@Param("id") int id);

    //Tìm đơn hàng theo status
    @Query(value = "select * from invoices where uid = :id and status = :status order by order_date desc", nativeQuery = true)
    List<Invoice> findByStatus(@Param("id") int id, @Param("status") String status);


    //Tìm đơn hàng theo tên sách đã mua
    @Query(value = "select * from invoices i where i.invoice_id in " +
            "(select id.invoice_id from invoice_details id join books b on id.b_id = b.b_id" +
            " where b.title LIKE Concat('%', :title, '%'))" +
            " AND i.uid = :id", nativeQuery = true)
    List<Invoice> findByBookTitle(@Param("id") int id, @Param("title") String title);

    @Query(value = "select distinct YEAR(order_date) from invoices", nativeQuery = true)
    List<Integer> getListYear();

    @Query("SELECT i FROM Invoice i LEFT JOIN FETCH i.payment ORDER BY i.orderDate DESC")
    List<Invoice> findAllByOrderByOrderDateDesc();

    @Query(value = "SELECT * FROM invoices ORDER BY order_date DESC", nativeQuery = true)
    List<Invoice> findRecentInvoices(Pageable pageable);
}
