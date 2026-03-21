package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.entity.Review;

@Repository
public interface ReviewRepository extends JpaRepository<Review, Integer> {
    // Tính rating trung bình
    @Query("SELECT COALESCE(AVG(r.rating), 0.0) FROM Review r WHERE r.invoiceDetail.book.bId = :bookId")
    double getRatingOfBook(@Param("bookId") Integer bookId);

}
