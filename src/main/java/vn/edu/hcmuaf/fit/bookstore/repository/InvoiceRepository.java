package vn.edu.hcmuaf.fit.bookstore.repository;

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

    @Query(value="select distinct YEAR(order_date) from invoices",nativeQuery = true)
    List<Integer> getListYear();

    /**
     * Admin: lấy toàn bộ đơn hàng, mới nhất trước.
     * Dùng ở: AdminOrderService.findAll() → GET /admin/orders
     */
    @Query(value = "SELECT * FROM invoices ORDER BY order_date DESC", nativeQuery = true)
    List<Invoice> findAllByOrderByOrderDateDesc();

    /**
     * Admin Dashboard: lấy 10 đơn hàng mới nhất.
     * Dùng ở: AdminOrderService.findRecentOrders() → GET /admin/dashboard
     */
    @Query(value = "SELECT * FROM invoices ORDER BY order_date DESC LIMIT 10", nativeQuery = true)
    List<Invoice> findTop10ByOrderByOrderDateDesc();
}
