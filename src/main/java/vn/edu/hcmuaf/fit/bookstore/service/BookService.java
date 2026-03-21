package vn.edu.hcmuaf.fit.bookstore.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.entity.Image;
import vn.edu.hcmuaf.fit.bookstore.entity.Promotion;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.ImageRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PromotionRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.ReviewRepository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
public class BookService {

    @Autowired
    private ImageRepository imageRepository;

    @Autowired
    private ReviewRepository reviewRepository;

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private PromotionRepository promotionRepository;

    public List<Book> listByCategory(String categoryName, int limit, int offset) {
        List<Book> books = bookRepository.listByCategory(categoryName, limit, offset);
        return books.stream()
                .map(this::mapOtherBean)
                .collect(Collectors.toList());    }

    public List<Book> getBookByListPromotion() {
        List<Book> books = bookRepository.getBookByListPromotion();
        return books.stream()
                .filter(Objects::nonNull)
                .map(this::mapOtherBean)
                .collect(Collectors.toList());
    }

    public List<Book> newBooks(int limit) {
        List<Book> books = bookRepository.newBooks(limit);
        return books.stream()
                .map(this::mapOtherBean)
                .collect(Collectors.toList());
    }

    public Book mapOtherBean(Book book) {
        if (book == null) return null;

        Image thumbnail = imageRepository.findThumbnailByBookId(book.getBId());
        book.setThumbnail(thumbnail);

        Double rating = reviewRepository.getRatingOfBook(book.getBId());
        book.setRating(rating != null ? rating : 0.0);

        if (book.getPromotion() != null) {
            Promotion promo = book.getPromotion();
            LocalDateTime now = LocalDateTime.now();

            // Kiểm tra tất cả các điều kiện: Active + Trong khoảng thời gian cho phép
            boolean isActive = (promo.getIsActive() != null && promo.getIsActive() != 0);
            boolean isStarted = (promo.getStartDate() == null || !now.isBefore(promo.getStartDate()));
            boolean isNotExpired = (promo.getEndDate() == null || !now.isAfter(promo.getEndDate()));

            if (isActive && isStarted && isNotExpired) {
                book.setPromotion(promo);
            } else {
                // Khuyến mãi không hợp lệ hoặc hết hạn
                book.setPromotion(null);
            }
        }

        if (book.getSoldQuantity() == null) book.setSoldQuantity(0);
        if (book.getStockQuantity() == null) book.setStockQuantity(0);

        return book;
    }


}