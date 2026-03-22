package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.db.QUERIES;
import vn.edu.hcmuaf.fit.bookstore.entity.VerifyEmail;

import java.sql.Timestamp;
import java.util.List;

@Repository
public interface VerifyEmailRepository extends JpaRepository<VerifyEmail, Integer> {

    @Modifying // BẮT BUỘC cho INSERT/UPDATE/DELETE
    @Transactional
    @Query(value = QUERIES.VERIFY_EMAIL.INSERT_VERIFY_EMAIL, nativeQuery = true)
    void insertVerifyEmail(String email, String token, Timestamp expiresAt);

    List<VerifyEmail> findByToken(String token);
}
