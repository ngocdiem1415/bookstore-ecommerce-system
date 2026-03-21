package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;

import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Integer> {


    @Query(value = "SELECT books.* FROM books JOIN categories on books.category_id = categories.category_id " +
            "WHERE categories.category_name = :category_name limit :limit offset :offset",
            nativeQuery = true)
    List<Book> listByCategory(@Param("category_name") String categoryName, @Param("limit") int limit, @Param("offset") int offset );

    @Query(value = "select * from books",
            nativeQuery = true)
    List<Book> getBookByListPromotion();

    @Query(value = "select * from books where update_at < NOW()- INTERVAL 1 MONTH limit :limit ",
            nativeQuery = true)
    List<Book> newBooks(@Param("limit") int limit);

}
