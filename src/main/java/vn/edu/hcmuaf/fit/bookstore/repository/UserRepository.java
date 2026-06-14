package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.db.QUERIES;
import vn.edu.hcmuaf.fit.bookstore.entity.User;

import java.util.List;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {

    boolean existsByUsername(String username);

    boolean existsByEmail(String email);

    User findByUsername(String username);

    @Modifying
    @Query(value= QUERIES.USER.UPDATE_EMAIL_VERIFIED_BY_EMAIL, nativeQuery = true)
    void updateEmailVerifiedByEmail(String email);

    @Query(value= QUERIES.USER.TOTAL_USER_BY_DAY, nativeQuery = true)
    int totalUserByDay();
}