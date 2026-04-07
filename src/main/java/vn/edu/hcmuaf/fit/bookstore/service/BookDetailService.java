package vn.edu.hcmuaf.fit.bookstore.service;


import lombok.RequiredArgsConstructor;
import org.hibernate.Hibernate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.exception.ResourceNotFoundException;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class BookDetailService {
    private final BookRepository bookRepository;
    private final BookService bookService;

    @Transactional(readOnly = true)
    public Book getBookDetail(int id) {
        Book book = bookRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Sách không tồn tại"));
        book = bookService.mapOtherBean(book);

        if (book.getImages() != null) {
            book.getImages().size(); // Gọi size() để Hibernate thực hiện lệnh SELECT images
        }
        if (book.getReviews() != null) {
            book.getReviews().size();
        }
        return book;
    }

    @Transactional(readOnly = true)
    public List<Book> getRelatedBooks(int categoryId, int bookId) {
        return bookRepository.findRelatedBooks(categoryId,bookId)
                .stream()
                .map(bookService::mapOtherBean)
                .collect(Collectors.toList());
    }
}
