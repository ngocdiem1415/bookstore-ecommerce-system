package vn.edu.hcmuaf.fit.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.service.BookService;

import java.util.List;

@Controller
public class HomeController {
    @Autowired
    private BookService bookDetailService;

    @Autowired
    private BookService bookService;

    public HomeController(BookService bookDetailService, BookService bookService) {
        this.bookDetailService = bookDetailService;
        this.bookService = bookService;
    }

    // GET /home
    @GetMapping("/home")
    public String home(Model model) {

        // Sách mới
        List<Book> newBooks = bookDetailService.newBooks(10);
        model.addAttribute("newBooks", newBooks);

        // Sách theo khuyến mãi
        List<Book> bookByPromotion = bookDetailService.getBookByListPromotion();
        model.addAttribute("bookByPromotion", bookByPromotion);

        // Văn học
        model.addAttribute("literatureBooks",
                bookDetailService.listByCategory("Văn học", 4, 0));

        // Tiểu thuyết
        model.addAttribute("novelsBooks",
                bookDetailService.listByCategory("Tiểu thuyết", 4, 0));

        // Truyện tranh
        model.addAttribute("comicBooks",
                bookDetailService.listByCategory("Truyện Tranh", 4, 0));

        // Khác
        model.addAttribute("otherBooks",
                bookDetailService.listByCategory("Khác", 4, 0));
        return "home";
    }

    @PostMapping("/home")
    public String redirectToDetail(@RequestParam(required = false) String id) {
        if (id != null && !id.trim().isEmpty()) {
            return "redirect:/book-detail?id=" + id;
        }
        return "redirect:/home";
    }
}
