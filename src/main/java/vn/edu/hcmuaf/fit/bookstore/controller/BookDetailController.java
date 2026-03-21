package vn.edu.hcmuaf.fit.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import vn.edu.hcmuaf.fit.bookstore.service.BookDetailService;
import vn.edu.hcmuaf.fit.bookstore.service.ReviewService;

@Controller
public class BookDetailController {
    @Autowired
    private BookDetailService bookService;

    @Autowired
    private ReviewService reviewService;

}
