package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.edu.hcmuaf.fit.bookstore.entity.Promotion;

public interface PromotionRepository extends JpaRepository<Promotion, Integer> {

}
