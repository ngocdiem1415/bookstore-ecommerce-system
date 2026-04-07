package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.db.QUERIES;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;

import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Integer> {

    @Query(value = QUERIES.BOOK.SELECT_LIST_NEW_BOOK,nativeQuery = true)
    List<Book> findTop10ByOrderByCreateAtDesc(int limit);

    @Query(value = QUERIES.BOOK.SELECT_BOOK_BY_LIST_PROMOTION,nativeQuery = true)
    List<Book> getBookByListPromotion();

    @Query(value = QUERIES.BOOK.SELECT_BOOK_BY_CATEGORY,nativeQuery = true)
    List<Book> listByCategory(String categoryName,int limit,int offset );

    @Query(value = QUERIES.BOOK.SELECT_RELATED_BOOKS, nativeQuery = true)
    List<Book> findRelatedBooks(Integer categoryId, Integer bookId);

    //Hàng cũ nhất
    @Query(value = QUERIES.BOOK.SELECT_BOOK_UPDATE_DESC, nativeQuery = true)
    List<Book> findByBookUpdateDESC(@Param("limit") int limit,
                                    @Param("offset") int offset,
                                    @Param("p_id") Integer publisherId,
                                    @Param("category_id") Integer categoryId,
                                    @Param("firstPrice") Integer minPrice,
                                    @Param("secondPrice") Integer maxPrice,
                                    @Param("rating") Integer totalRating,
                                    @Param("find") String findWord);

    //Hàng mới nhất
    @Query(value = QUERIES.BOOK.SELECT_BOOK_UPDATE_ASC, nativeQuery = true)
    List<Book> findByBookUpdateASC(@Param("limit") int limit,
                                   @Param("offset") int offset,
                                   @Param("p_id") Integer publisherId,
                                   @Param("category_id") Integer categoryId,
                                   @Param("firstPrice") Integer minPrice,
                                   @Param("secondPrice") Integer maxPrice,
                                   @Param("rating") Integer totalRating,
                                   @Param("find") String findWord);
    //Giá giảm dần
    @Query(value = QUERIES.BOOK.SELECT_BOOK_PRICE_DESC, nativeQuery = true)
    List<Book> findByPriceDESC(@Param("limit") int limit,
                               @Param("offset") int offset,
                               @Param("p_id") Integer publisherId,
                               @Param("category_id") Integer categoryId,
                               @Param("firstPrice") Integer minPrice,
                               @Param("secondPrice") Integer maxPrice,
                               @Param("rating") Integer totalRating,
                               @Param("find") String findWord);
    //Giá thấp nhất
    @Query(value = QUERIES.BOOK.SELECT_BOOK_PRICE_ASC, nativeQuery = true)
    List<Book> findByPriceASC(@Param("limit") int limit,
                              @Param("offset") int offset,
                              @Param("p_id") Integer publisherId,
                              @Param("category_id") Integer categoryId,
                              @Param("firstPrice") Integer minPrice,
                              @Param("secondPrice") Integer maxPrice,
                              @Param("rating") Integer totalRating,
                              @Param("find") String findWord);

    @Query(value = QUERIES.BOOK.SELECT_ALL_BOOK_DISCOUNT, nativeQuery = true)
    List<Book> listProductDiscount(@Param("limit") int limit,
                                   @Param("offset") int offset,
                                   @Param("p_id") Integer publisherId,
                                   @Param("category_id") Integer categoryId,
                                   @Param("firstPrice") Integer minPrice,
                                   @Param("secondPrice") Integer maxPrice,
                                   @Param("rating") Integer totalRating,
                                   @Param("find") String findWord);

    @Query(value = QUERIES.BOOK.SELECT_ALL_BOOK_FILTER, nativeQuery = true)
    List<Book> listProductFilter(@Param("limit") int limit,
                                 @Param("offset") int offset,
                                 @Param("p_id") Integer publisherId,
                                 @Param("category_id") Integer categoryId,
                                 @Param("firstPrice") Integer minPrice,
                                 @Param("secondPrice") Integer maxPrice,
                                 @Param("rating") Integer totalRating,
                                 @Param("find") String findWord);
}
