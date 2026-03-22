package vn.edu.hcmuaf.fit.bookstore.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;

@Service
public class BookStockService {

    @Autowired
    private BookRepository bookRepository;

//    public BookStockProjection getBookStockById(Integer bookId) {
//        return bookRepository.getBookStockById(bookId);
//    }
}
