package vn.edu.hcmuaf.fit.bookstore.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.entity.Review;
import vn.edu.hcmuaf.fit.bookstore.service.BookDetailService;
import vn.edu.hcmuaf.fit.bookstore.service.ReviewService;

import java.util.Arrays;
import java.util.List;

@Controller
@RequestMapping("/book-detail")
@RequiredArgsConstructor
public class BookDetailController {
    private final BookDetailService bookService;
    private final ReviewService reviewService;

    @GetMapping
    public String getBookDetail(@RequestParam("id") Integer productId, Model model) {
        // Tìm sách theo ID
        Book book = bookService.getBookDetail(productId);

        // Lấy review và xử lý mô tả (chia đoạn)
        Review review = reviewService.getReviewsForBookCurrent(productId);
        List<String> paragraphs = Arrays.asList(book.getDescription().split("\n"));

        // Lấy sách liên quan
        int categoryId = book.getCategory().getCategoryId();
        List<Book> relatedBooks = bookService.getRelatedBooks(categoryId, productId);

        model.addAttribute("book", book);
        model.addAttribute("images", book.getImages());
        model.addAttribute("paragraphs", paragraphs);
        model.addAttribute("relatedBooks", relatedBooks);
        model.addAttribute("review", review);

        return "bookDetail";
    }
}
