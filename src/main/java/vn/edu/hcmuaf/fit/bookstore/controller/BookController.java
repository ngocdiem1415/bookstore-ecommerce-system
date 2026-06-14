package vn.edu.hcmuaf.fit.bookstore.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.entity.Category;
import vn.edu.hcmuaf.fit.bookstore.entity.Publisher;
import vn.edu.hcmuaf.fit.bookstore.entity.Review;
import vn.edu.hcmuaf.fit.bookstore.service.BookDetailService;
import vn.edu.hcmuaf.fit.bookstore.service.CategoryService;
import vn.edu.hcmuaf.fit.bookstore.service.PublisherService;
import vn.edu.hcmuaf.fit.bookstore.service.ReviewService;
import java.util.Arrays;
import java.util.List;

@Controller
@RequestMapping("/books")
@RequiredArgsConstructor
public class BookController {
    private final BookDetailService bookDetailService;
    private final CategoryService categoryService;
    private final PublisherService publisherService;
    private final ReviewService reviewService;

    @GetMapping
    public String listBook(Model model) {
        List<Category> categories = categoryService.listCategory();
        List<Publisher> publishers = publisherService.findAll();

        model.addAttribute("categories", categories);
        model.addAttribute("publishers", publishers);
        return "listBook";
    }

    @GetMapping("/{id}")
    public String getBookDetail(@PathVariable("id") Integer productId, Model model) {
        // Tìm sách theo ID
        Book book = bookDetailService.getBookDetail(productId);

        // Lấy review và xử lý mô tả (chia đoạn)
        List<Review> review = reviewService.getReviewsForBookCurrent(productId);
        List<String> paragraphs = Arrays.asList(book.getDescription().split("\n"));

        // Lấy sách liên quan
        int categoryId = book.getCategory().getCategoryId();
        List<Book> relatedBooks = bookDetailService.getRelatedBooks(categoryId, productId);

        model.addAttribute("book", book);
        model.addAttribute("images", book.getImages());
        model.addAttribute("paragraphs", paragraphs);
        model.addAttribute("relatedBooks", relatedBooks);
        model.addAttribute("review", review);

        return "bookDetail";
    }

}
