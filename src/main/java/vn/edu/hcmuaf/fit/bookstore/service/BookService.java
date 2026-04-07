package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.hibernate.Hibernate;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.dto.BookFilterRequest;
import vn.edu.hcmuaf.fit.bookstore.dto.BookFilterResponse;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.entity.Image;
import vn.edu.hcmuaf.fit.bookstore.entity.Promotion;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.ImageRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PromotionRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.ReviewRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.function.Predicate;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class BookService {
    private final ImageRepository imageRepository;
    private final ReviewRepository reviewRepository;
    private final BookRepository bookRepository;
    private final PromotionRepository promotionRepository;

    @Transactional(readOnly = true)
    public List<Book> listByCategory(String categoryName, int limit, int offset) {
        List<Book> books = bookRepository.listByCategory(categoryName, limit, offset);
        return books.stream()
                .map(this::mapOtherBean)
                .collect(Collectors.toList());    }

    @Transactional(readOnly = true)
    public List<Book> getBookByListPromotion() {
        List<Book> books = bookRepository.getBookByListPromotion();
        return books.stream()
                .filter(Objects::nonNull)
                .map(this::mapOtherBean)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<Book> newBooks(int limit) {
        List<Book> books = bookRepository.findTop10ByOrderByCreateAtDesc(limit);
        return books.stream()
                .map(this::mapOtherBean)
                .collect(Collectors.toList());
    }

    //Chỉ nạp đủ đữ liệu ban đầu cho trang Home
    @Transactional(readOnly = true)
    public Book mapOtherBean(Book book) {
        if (book == null) return null;
        Image thumbnail = imageRepository.findThumbnailByBookId(book.getBId());
        book.setThumbnail(thumbnail);
        Hibernate.initialize(book.getCategory());
        Hibernate.initialize(book.getPublisher());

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

    @Transactional(readOnly = true)
    public List<Book> listProductsTest(int limit, int offset, String publisher, String category, String firstPrice, String secondPrice,
                                       String rating, String sort, String findWord) {

        System.out.println(
                "limit: " + limit +
                        "; offset: " + offset +
                        "; publisher: " + publisher +
                        "; category: " + category +
                        "; firstPrice: " + firstPrice +
                        "; secondPrice: " + secondPrice +
                        "; rating: " + rating +
                        "; sort: " + sort +
                        "; findWord: " + findWord
        );
        List<Book> books = new ArrayList<>();
        try {
            Integer publisherId = (!"".equals(publisher)) ? Integer.parseInt(publisher) : null;
            Integer categoryId = (!"".equals(category)) ? Integer.parseInt(category) : null;
            Integer minPrice = (!"".equals(firstPrice)) ? Integer.parseInt(firstPrice) : null;
            Integer maxPrice = (!"".equals(secondPrice)) ? Integer.parseInt(secondPrice) : null;
            Integer totalRating = (!"".equals(rating)) ? Integer.parseInt(rating) : null;

            switch (sort) {
                case "0":
                    System.out.println("Hàng mới nhất");
                    books = bookRepository.findByBookUpdateDESC(limit, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
                case "1":
                    //Hàng cũ nhất
                    System.out.println("Hàng cũ nhất");
                    books = bookRepository.findByBookUpdateASC(limit, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
                case "2":
                    //Giá tăng dần
                    System.out.println("Giá tăng dần");
                    books = bookRepository.findByPriceASC(limit, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
                case "3":
                    //Giá giảm dần
                    System.out.println("Giá giảm dần");
                    books = bookRepository.findByPriceDESC(limit, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;

                case "4":
                    //Hàng gỉam giá
                    System.out.println("Hàng gỉam giá");
                    books = bookRepository.listProductDiscount(limit, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;

                default:
                    // Không sort
                    try {
                        books = bookRepository.listProductFilter(limit, offset, publisherId, categoryId
                                , minPrice, maxPrice, totalRating, findWord);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                    break;

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return books.stream()
                .map(book -> mapOtherBean(book))
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public int totalBooks() {
        try {
            return (int) bookRepository.count();
        } catch (Exception e) {
            e.printStackTrace();
            return 0; // Trả về 0 nếu có lỗi
        }
    }

    @Transactional
    public BookFilterResponse convertToDTO(Book book) {
        BookFilterResponse dto = new BookFilterResponse();
        dto.setBId(book.getBId());
        dto.setTitle(book.getTitle());
        dto.setThumbnail(book.getThumbnail().getSourceImg());
        dto.setOriginalPrice(book.getOriginalPrice());
        if (book.getPromotion() != null) {
            dto.setPromotionId(book.getPromotion().getPromotionId());
            dto.setPromotion(book.getPromotion().getDiscount());
            dto.setSalePrice(book.getSalePrice());
        }
        dto.setRating(book.getRating());
        return dto;
    }

}