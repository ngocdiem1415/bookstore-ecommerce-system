package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.entity.Review;

@Repository
public interface ReviewRepository extends JpaRepository<Review, Integer> {

    // Tính rating trung bình
    @Query(value = "SELECT COALESCE(AVG(r.rating), 0.0) FROM Review r WHERE r.invoiceDetail.book.bId = :bookId", nativeQuery = true)
    double getRatingOfBook(@Param("bookId") Integer bookId);

    @Query(value = "SELECT * FROM reviews WHERE b_id = :b_id ORDER BY review_date DESC", nativeQuery = true)
    Review getReviewsByBookIdCurrent(Integer b_id);

    boolean existsByUser_UidAndInvoiceDetail_Invoice_InvoiceId(
            int userId,
            int invoiceId
    );
}
