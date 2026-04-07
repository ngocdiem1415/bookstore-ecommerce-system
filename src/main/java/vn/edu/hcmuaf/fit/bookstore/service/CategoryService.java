package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import vn.edu.hcmuaf.fit.bookstore.entity.Category;
import vn.edu.hcmuaf.fit.bookstore.repository.CategoryRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CategoryService {
    private final CategoryRepository categoryRepository;

    public List<Category> listCategory() {
        return categoryRepository.findAllByOrderByUpdateAtDesc();
    }
}
