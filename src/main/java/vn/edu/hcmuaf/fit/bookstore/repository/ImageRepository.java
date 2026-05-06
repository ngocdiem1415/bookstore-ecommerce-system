package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Image;

@Repository
public interface ImageRepository extends JpaRepository<Image, Integer> {

    /**
     * Tìm ảnh thumbnail (is_thumbnail = 1) của sách.
     * Dùng ở: BookService.mapOtherBean(), AdminBookService.findAll()
     */
    @Query(value = "SELECT * FROM images WHERE b_id = :bookId AND is_thumbnail = 1 LIMIT 1", nativeQuery = true)
    Image findThumbnailByBookId(@Param("bookId") Integer bookId);

    /**
     * Xóa ảnh thumbnail cũ của sách (khi upload thumbnail mới).
     * Dùng ở: AdminBookService.update() — hasThumbnail = true
     */
    @Modifying
    @Transactional
    @Query(value = "DELETE FROM images WHERE b_id = :bookId AND is_thumbnail = 1", nativeQuery = true)
    void deleteThumbnailByBookId(@Param("bookId") Integer bookId);

    /**
     * Xóa toàn bộ ảnh phụ (is_thumbnail = 0) của sách (khi upload ảnh bổ sung mới).
     * Dùng ở: AdminBookService.update() — hasNewImages = true
     */
    @Modifying
    @Transactional
    @Query(value = "DELETE FROM images WHERE b_id = :bookId AND is_thumbnail = 0", nativeQuery = true)
    void deleteNonThumbnailByBookId(@Param("bookId") Integer bookId);

    /**
     * Xóa toàn bộ ảnh của sách (trước khi xóa sách).
     * Dùng ở: AdminBookService.delete()
     * Lý do không dùng CASCADE DELETE ở JPA:
     *   Image có @ManyToOne → Book, nếu xóa Book trước thì FK constraint có thể lỗi.
     *   Xóa ảnh trước, sau đó xóa Book là cách an toàn hơn.
     */
    @Modifying
    @Transactional
    @Query(value = "DELETE FROM images WHERE b_id = :bookId", nativeQuery = true)
    void deleteByBookId(@Param("bookId") Integer bookId);
}

