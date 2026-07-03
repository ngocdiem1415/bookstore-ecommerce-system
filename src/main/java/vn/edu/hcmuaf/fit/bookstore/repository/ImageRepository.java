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


    @Query(value = "SELECT * FROM images WHERE b_id = :bookId AND is_thumbnail = 1 LIMIT 1", nativeQuery = true)
    Image findThumbnailByBookId(@Param("bookId") Integer bookId);


    @Modifying
    @Transactional
    @Query(value = "DELETE FROM images WHERE b_id = :bookId AND is_thumbnail = 1", nativeQuery = true)
    void deleteThumbnailByBookId(@Param("bookId") Integer bookId);

    @Modifying
    @Transactional
    @Query(value = "DELETE FROM images WHERE b_id = :bookId AND is_thumbnail = 0", nativeQuery = true)
    void deleteNonThumbnailByBookId(@Param("bookId") Integer bookId);

    @Modifying
    @Transactional
    @Query(value = "DELETE FROM images WHERE b_id = :bookId", nativeQuery = true)
    void deleteByBookId(@Param("bookId") Integer bookId);
}

