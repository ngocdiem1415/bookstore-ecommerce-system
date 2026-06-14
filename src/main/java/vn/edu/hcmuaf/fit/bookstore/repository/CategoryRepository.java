package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.entity.Category;

import java.util.List;

@Repository
public interface CategoryRepository extends JpaRepository<Category, Integer> {
    List<Category> findAllByOrderByUpdateAtDesc();
    List<Category> findAll();
    boolean existsByCategoryNameIgnoreCase(String categoryName);

}
