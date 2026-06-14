package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.hibernate.Hibernate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import vn.edu.hcmuaf.fit.bookstore.dto.request.BookFilterRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.response.BookFilterResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.integration.cloudinary.ImageUploadService;
import vn.edu.hcmuaf.fit.bookstore.mapper.BookMapper;
import vn.edu.hcmuaf.fit.bookstore.repository.*;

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
    private final ImageUploadService cloudinaryUploader;
    private final CategoryRepository categoryRepository;
    private final PublisherRepository publisherRepository;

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

        double rating = reviewRepository.getRatingOfBook(book.getBId());
        book.setRating(rating);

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
                    log.info("Sorting: Hàng giảm giá");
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

    /**
     * Lấy tất cả sách kèm thumbnail — dùng cho trang /admin/products.
     * Tái sử dụng imageRepository.findThumbnailByBookId() đã có sẵn.
     */
    @Transactional(readOnly = true)
    public List<Book> findAllForAdmin() {
        List<Book> books = bookRepository.findAll();
        books.forEach(b -> {
            Image thumb = imageRepository.findThumbnailByBookId(b.getBId());
            b.setThumbnail(thumb);
        });
        return books;
    }

    /**
     * Lấy 1 sách theo ID kèm ảnh — dùng cho form edit.
     */
    @Transactional(readOnly = true)
    public Book findById(Integer id) {
        return bookRepository.findById(id).orElse(null);
    }

    @Transactional(readOnly = true)
    public Book findByIdForAdmin(Integer id) {
        Book book = bookRepository.findById(id).orElse(null);
        if (book == null) return null;

        Hibernate.initialize(book.getCategory());
        Hibernate.initialize(book.getPublisher());
        Hibernate.initialize(book.getPromotion());
        Hibernate.initialize(book.getImages());
        book.setThumbnail(imageRepository.findThumbnailByBookId(book.getBId()));
        return book;
    }

    /**
     * Admin thêm sách mới + upload ảnh lên Cloudinary.
     *
     * @param book        Entity đã set title, author, price...
     * @param categoryId  ID danh mục
     * @param publisherId ID nhà xuất bản
     * @param promotionId ID CTKM (null = không áp dụng)
     * @param thumbnail   File ảnh trưng bày (MultipartFile)
     * @param extraImages Danh sách ảnh bổ sung
     */
    @Transactional
    public Book adminSave(Book book,
                          Integer categoryId, Integer publisherId, Integer promotionId,
                          MultipartFile thumbnail, List<MultipartFile> extraImages) {
        // Gán quan hệ
        if (categoryId  != null) categoryRepository.findById(categoryId).ifPresent(book::setCategory);
        if (publisherId != null) publisherRepository.findById(publisherId).ifPresent(book::setPublisher);
        if (promotionId != null && promotionId != 0)
            promotionRepository.findById(promotionId).ifPresent(book::setPromotion);

        Book saved = bookRepository.save(book);
        log.info("Admin created book ID={}: {}", saved.getBId(), saved.getTitle());

        // Upload & lưu ảnh — tái sử dụng imageRepository đã có sẵn
        uploadAndSaveImages(saved, thumbnail, extraImages);
        return saved;
    }

    /**
     * Admin sửa sách. Nếu có ảnh mới → thay thế ảnh cũ.
     */
    @Transactional
    public Book adminUpdate(Integer id, Book updated,
                            Integer categoryId, Integer publisherId, Integer promotionId,
                            MultipartFile thumbnail, List<MultipartFile> extraImages) {
        Book existing = bookRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Book not found: " + id));
        // Cập nhật các trường cơ bản
        existing.setTitle(updated.getTitle());
        existing.setAuthor(updated.getAuthor());
        existing.setPublishYear(updated.getPublishYear());
        existing.setDimensions(updated.getDimensions());
        existing.setWeight(updated.getWeight());
        existing.setPageCount(updated.getPageCount());
        existing.setFormat(updated.getFormat());
        existing.setOriginalPrice(updated.getOriginalPrice());
        existing.setDescription(updated.getDescription());
        existing.setStatus(updated.getStatus());
        existing.setStockQuantity(updated.getStockQuantity());

        // Gán lại quan hệ
        if (categoryId  != null) categoryRepository.findById(categoryId).ifPresent(existing::setCategory);
        if (publisherId != null) publisherRepository.findById(publisherId).ifPresent(existing::setPublisher);
        if (promotionId != null && promotionId != 0)
            promotionRepository.findById(promotionId).ifPresent(existing::setPromotion);
        else
            existing.setPromotion(null);

        // Thay ảnh mới nếu có
        if (thumbnail != null && !thumbnail.isEmpty()) {
            imageRepository.deleteThumbnailByBookId(id);
            saveOneImage(existing, thumbnail, 1);
        }
        boolean hasNewExtras = extraImages != null &&
                extraImages.stream().anyMatch(f -> f != null && !f.isEmpty());
        if (hasNewExtras) {
            imageRepository.deleteNonThumbnailByBookId(id);
            extraImages.stream().filter(f -> f != null && !f.isEmpty())
                    .forEach(f -> saveOneImage(existing, f, 0));
        }

        Book saved = bookRepository.save(existing);
        log.info("Admin updated book ID={}", id);
        return saved;
    }


    @Transactional
    public void adminDelete(Integer id) {
        if (!bookRepository.existsById(id))
            throw new RuntimeException("Book not found: " + id);
        imageRepository.deleteByBookId(id); // xóa ảnh trước tránh FK lỗi
        bookRepository.deleteById(id);
        log.info("Admin deleted book ID={}", id);
    }


    /** Upload thumbnail (isThumbnail=1) và ảnh phụ (isThumbnail=0), lưu vào DB. */
    private void uploadAndSaveImages(Book book, MultipartFile thumbnail,
                                     List<MultipartFile> extras) {
        if (thumbnail != null && !thumbnail.isEmpty())
            saveOneImage(book, thumbnail, 1);
        if (extras != null)
            extras.stream().filter(f -> f != null && !f.isEmpty())
                    .forEach(f -> saveOneImage(book, f, 0));
    }

    /** Upload 1 file lên Cloudinary và persist Image entity. */
    private void saveOneImage(Book book, MultipartFile file, int isThumbnail) {
        if (!isValidImage(file)) {
            log.warn("Invalid image file: {}", file.getOriginalFilename());
            throw new IllegalArgumentException("Invalid image file: " + file.getOriginalFilename());
        }
        try {
            String url = cloudinaryUploader.upload(file);
            Image img = new Image();
            img.setBook(book);
            img.setSourceImg(url);
            img.setIsThumbnail(isThumbnail); // 1=thumbnail, 0=phụ (Integer field)
            imageRepository.save(img);
        } catch (Exception e) {
            log.error("Failed to upload image for book {}: {}", book.getBId(), e.getMessage());
            throw new RuntimeException("Failed to upload product image", e);
        }
    }

    /** Kiểm tra MIME type ảnh hợp lệ. */
    private boolean isValidImage(MultipartFile file) {
        String ct = file.getContentType();
        return ct != null && (ct.startsWith("image/jpeg") || ct.startsWith("image/png")
                || ct.startsWith("image/gif") || ct.startsWith("image/webp"));
    }
}
