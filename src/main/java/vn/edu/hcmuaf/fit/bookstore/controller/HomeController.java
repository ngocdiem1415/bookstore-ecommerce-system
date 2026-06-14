package vn.edu.hcmuaf.fit.bookstore.controller;

import lombok.RequiredArgsConstructor;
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
@RequiredArgsConstructor
public class HomeController {
    private final BookService bookService;

    @GetMapping({"/home", "", "/"})
    public String home(Model model) {

        // Sách mới
        List<Book> newBooks = bookService.newBooks(10);
        model.addAttribute("newBooks", newBooks);

        // Lấy sản phẩm theo promotionId trong ngày
        List<Book> bookByPromotion = bookService.getBookByListPromotion();
        model.addAttribute("bookByPromotion", bookByPromotion);

        // Văn học
        model.addAttribute("literatureBooks",
                bookService.listByCategory("Văn học", 4, 0));

        // Tiểu thuyết
        model.addAttribute("novelsBooks",
                bookService.listByCategory("Tiểu thuyết", 4, 0));

        // Truyện tranh
        model.addAttribute("comicBooks",
                bookService.listByCategory("Truyện Tranh", 4, 0));

        // Khác
        model.addAttribute("otherBooks",
                bookService.listByCategory("Khác", 4, 0));
        return "home";
    }

}
