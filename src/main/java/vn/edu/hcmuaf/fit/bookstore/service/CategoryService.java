package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Category;
import vn.edu.hcmuaf.fit.bookstore.repository.CategoryRepository;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class CategoryService {
    private final CategoryRepository categoryRepository;

    public List<Category> listCategory() {
        return categoryRepository.findAllByOrderByUpdateAtDesc();
    }

    public List<Category> findAll() {
        return categoryRepository.findAll();
    }

    public Category findById(Integer id) {
        return categoryRepository.findById(id).orElse(null);
    }

    /**
     * Tạo danh mục mới.
     */
    @Transactional
    public Category create(String categoryName) {
        if (categoryName == null || categoryName.isBlank())
            throw new IllegalArgumentException("Tên danh mục không được để trống");
        Category cat = new Category();
        cat.setCategoryName(categoryName);
        log.info("Created category: {}", categoryName);
        return categoryRepository.save(cat);
    }

    /**
     * Cập nhật tên danh mục.
     */
    @Transactional
    public Category update(Integer id, String categoryName) {
        Category cat = categoryRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Category not found: " + id));
        cat.setCategoryName(categoryName);
        log.info("Updated category ID={}: {}", id, categoryName);
        return categoryRepository.save(cat);
    }

    /**
     * Xóa danh mục.
     */
    @Transactional
    public void delete(Integer id) {
        if (!categoryRepository.existsById(id))
            throw new RuntimeException("Category not found: " + id);
        categoryRepository.deleteById(id);
        log.info("Deleted category ID={}", id);
    }
}

