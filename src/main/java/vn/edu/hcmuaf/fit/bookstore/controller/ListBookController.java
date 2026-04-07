package vn.edu.hcmuaf.fit.bookstore.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import vn.edu.hcmuaf.fit.bookstore.entity.Category;
import vn.edu.hcmuaf.fit.bookstore.entity.Publisher;
import vn.edu.hcmuaf.fit.bookstore.service.BookDetailService;
import vn.edu.hcmuaf.fit.bookstore.service.CategoryService;
import vn.edu.hcmuaf.fit.bookstore.service.PublisherService;

import java.util.List;

@Controller
@RequestMapping("/books")
@RequiredArgsConstructor
public class ListBookController {
    private final BookDetailService bookDetailService;
    private final CategoryService categoryService;
    private final PublisherService publisherService;

    @GetMapping
    public String listBook(Model model) {
        List<Category> categories = categoryService.listCategory();
        List<Publisher> publishers = publisherService.listPublisher();

        model.addAttribute("categories", categories);
        model.addAttribute("publishers", publishers);
        return "listBook";
    }

}
