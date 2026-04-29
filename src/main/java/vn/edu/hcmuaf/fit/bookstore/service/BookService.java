package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.hibernate.Hibernate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.dto.request.BookFilterRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.response.BookFilterResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.mapper.BookMapper;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.ImageRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PromotionRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.ReviewRepository;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class BookService {
    private final ImageRepository imageRepository;
    private final ReviewRepository reviewRepository;
    private final BookRepository bookRepository;
    private final PromotionRepository promotionRepository;
    private final BookMapper bookMapper;
    private final LogService logService;

    @Transactional(readOnly = true)
    public List<Book> listByCategory(String categoryName, int limit, int offset) {
        List<Book> books = bookRepository.listByCategory(categoryName, limit, offset);
        return books.stream()
                .map(this::mapOtherBean)
                .collect(Collectors.toList());
    }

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
    public Map<String, Object> getFilteredBooks(BookFilterRequestDTO request, int page, int maxItems, String findWord) {
        int offset = (page - 1) * maxItems;
        log.info("Filtering Books - Page: {}, MaxItems: {}, Request: {}", page, maxItems, request);

        List<Book> books = new ArrayList<>();
        try {
            Integer publisherId = request.getPublisherAsInt();
            Integer categoryId = request.getCategoryAsInt();
            Integer minPrice = request.getFirstPriceAsInt();
            Integer maxPrice = request.getSecondPriceAsInt();
            Integer totalRating = request.getRatingAsInt();
            String sort = request.getSortAsString();

            switch (sort) {
                case "0":
                    log.info("Sorting: Hàng mới nhất");
                    books = bookRepository.findByBookUpdateDESC(maxItems, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
                case "1":
                    log.info("Sorting: Hàng cũ nhất");
                    books = bookRepository.findByBookUpdateASC(maxItems, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
                case "2":
                    log.info("Sorting: Giá tăng dần");
                    books = bookRepository.findByPriceASC(maxItems, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
                case "3":
                    log.info("Sorting: Giá giảm dần");
                    books = bookRepository.findByPriceDESC(maxItems, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
                case "4":
                    log.info("Sorting: Hàng gỉam giá");
                    books = bookRepository.listProductDiscount(maxItems, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
                default:
                    books = bookRepository.listProductFilter(maxItems, offset, publisherId, categoryId
                            , minPrice, maxPrice, totalRating, findWord);
                    break;
            }
        } catch (Exception e) {
            log.error("Error while filtering books", e);
        }
        List<BookFilterResponseDTO> dtoList = books.stream()
                .map(this::mapOtherBean)
                .map(bookMapper::toFilterResponseDTO)
                .collect(Collectors.toList());

        int totalItems = totalBooks();

        return Map.of(
                "products", dtoList,
                "totalItems", totalItems,
                "totalItemsOnPage", dtoList.size()
        );
    }

    @Transactional(readOnly = true)
    public int totalBooks() {
        try {
            return (int) bookRepository.count();
        } catch (Exception e) {
            log.error("Error counting total books", e);
            return 0;
        }
    }

    public Map<String, Object> getFilteredBooksWithLog(
            BookFilterRequestDTO filter, int page, int maxItems, String findWord,
            Integer userId, String sessionId, String ip) {

        Map<String, Object> result = getFilteredBooks(filter, page, maxItems, findWord);

        if (findWord != null && !findWord.trim().isEmpty()) {
            String responseInfo = "Returned: " + result.get("totalItemsOnPage")
                    + " / " + result.get("totalItems") + " books";
            Log logEntry = new Log(userId, sessionId, ip, LogLevel.INFO,
                    "book", "FILTER_BOOKS", false, filter.toString(), responseInfo);
            logService.insert(logEntry);
        }

        return result;
    }

    /**
     * Ghi log khi có lỗi filter sách.
     */
    public void logFilterError(BookFilterRequestDTO filter, String errorMsg,
                               Integer userId, String sessionId, String ip) {
        Log logEntry = new Log(userId, sessionId, ip, LogLevel.WARNING,
                "book", "FILTER_BOOKS_FAIL", false,
                "Request error: " + filter.toString(), errorMsg);
        logService.insert(logEntry);
    }
}