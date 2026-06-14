package vn.edu.hcmuaf.fit.bookstore.mapper;

import org.springframework.stereotype.Component;
import vn.edu.hcmuaf.fit.bookstore.dto.request.admin.*;
import vn.edu.hcmuaf.fit.bookstore.dto.response.admin.*;
import vn.edu.hcmuaf.fit.bookstore.entity.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

/**
 * AdminMapper — convert Entity ↔ DTO cho tầng admin.
 *
 * Vai trò:
 *  - toEntity: Request DTO → Entity (khi admin tạo/sửa resource)
 *  - toResponseDTO: Entity → Response DTO (khi trả dữ liệu về frontend)
 *
 * Tại sao cần Mapper riêng cho admin?
 *  - BookMapper hiện có chỉ phục vụ storefront (toFilterResponseDTO)
 *  - Admin cần các field khác: stockQuantity, categoryName, status...
 *  - Tách riêng tránh breaking change cho BookMapper đang dùng ở nhiều nơi
 */
@Component
public class AdminMapper {

    public Book toBookEntity(AdminBookRequestDTO dto) {
        Book b = new Book();
        b.setTitle(dto.getTitle());
        b.setAuthor(dto.getAuthor());
        b.setPublishYear(dto.getPublishYear());
        b.setDimensions(dto.getDimensions());
        b.setWeight(dto.getWeight());
        b.setPageCount(dto.getPageCount());
        b.setFormat(dto.getFormat());
        b.setOriginalPrice(dto.getOriginalPrice());
        b.setDescription(dto.getDescription());
        b.setStatus(dto.getStatus() != null ? dto.getStatus() : 1);
        b.setStockQuantity(dto.getQuantity() != null ? dto.getQuantity() : 0);
        return b;
    }

    /**
     * Book entity → AdminBookResponseDTO.
     * Chỉ expose field cần thiết, tránh serialize lazy collections.
     */
    public AdminBookResponseDTO toBookResponseDTO(Book book) {
        if (book == null) return null;
        AdminBookResponseDTO dto = new AdminBookResponseDTO();
        dto.setBId(book.getBId());
        dto.setTitle(book.getTitle());
        dto.setAuthor(book.getAuthor());
        dto.setOriginalPrice(book.getOriginalPrice());
        dto.setSalePrice(book.getSalePrice());
        dto.setStatus(book.getStatus());
        dto.setStockQuantity(book.getStockQuantity());
        dto.setSoldQuantity(book.getSoldQuantity());

        // Lấy tên danh mục (nếu đã load)
        if (book.getCategory() != null) {
            dto.setCategoryId(book.getCategory().getCategoryId());
            dto.setCategoryName(book.getCategory().getCategoryName());
        }

        // Lấy tên NXB (pName theo entity Publisher.java)
        if (book.getPublisher() != null) {
            dto.setPublisherId(book.getPublisher().getPId());
            dto.setPublisherName(book.getPublisher().getPName());
        }

        // Lấy CTKM
        if (book.getPromotion() != null) {
            dto.setPromotionId(book.getPromotion().getPromotionId());
            dto.setPromotionName(book.getPromotion().getPromotionName());
            dto.setDiscountPercent(book.getPromotion().getDiscount() * 100); // 0.30 → 30.0
        }

        dto.setPublishYear(book.getPublishYear());
        dto.setDimensions(book.getDimensions());
        dto.setWeight(book.getWeight());
        dto.setPageCount(book.getPageCount());
        dto.setFormat(book.getFormat());
        dto.setDescription(book.getDescription());
        dto.setUpdatedAt(book.getUpdateAt());

        // Lấy URL thumbnail bằng cách duyệt qua transient thumbnail hoặc danh sách images
        dto.setThumbnail(getBookThumbnailUrl(book));

        if (book.getImages() != null) {
            dto.setImages(book.getImages().stream()
                    .filter(img -> img.getIsThumbnail() == null || img.getIsThumbnail() == 0)
                    .map(Image::getSourceImg)
                    .collect(Collectors.toList()));
        }

        return dto;
    }

    /** Danh sách Book → Danh sách AdminBookResponseDTO */
    public List<AdminBookResponseDTO> toBookResponseDTOList(List<Book> books) {
        if (books == null) return Collections.emptyList();
        return books.stream().map(this::toBookResponseDTO).collect(Collectors.toList());
    }

    /**
     * Invoice entity → AdminOrderResponseDTO.
     *
     * Không expose: User.password, User.verificationCode
     * Payment: lấy từ invoiceDetails (nếu cần tổng tiền phải tính thủ công)
     */
    public AdminOrderResponseDTO toOrderResponseDTO(Invoice invoice) {
        if (invoice == null) return null;
        AdminOrderResponseDTO dto = new AdminOrderResponseDTO();
        dto.setInvoiceId(invoice.getInvoiceId());
        dto.setRecipientName(invoice.getRecipientName());
        dto.setRecipientPhone(invoice.getRecipientPhone());
        dto.setAddress(invoice.getAddress());
        dto.setOrderDate(invoice.getOrderDate());
        dto.setShippingFee(invoice.getShippingFee());

        // Trạng thái đơn: trả String thay vì enum raw
        if (invoice.getStatus() != null)
            dto.setStatus(invoice.getStatus().name());

        // Tính tổng tiền từ chi tiết đơn hàng
        if (invoice.getInvoiceDetails() != null) {
            BigDecimal total = invoice.getInvoiceDetails().stream()
                    .map(d -> d.getUnitPrice().multiply(BigDecimal.valueOf(d.getQuantity())))
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
            dto.setTotalAmount(total.add(invoice.getShippingFee() != null
                    ? invoice.getShippingFee() : BigDecimal.ZERO));
        }

        // Thông tin khách hàng — tối thiểu, không lộ password
        if (invoice.getUser() != null) {
            dto.setUserId(invoice.getUser().getUid());
            dto.setUsername(invoice.getUser().getUsername());
        }

        // Lấy thông tin thanh toán từ OneToOne payment mới thêm
        if (invoice.getPayment() != null) {
            Integer method = invoice.getPayment().getPaymentMethod();
            dto.setPaymentMethod(method != null && method == 2 ? "VNPAY" : "COD");
            if (invoice.getPayment().getPaymentStatus() != null) {
                dto.setPaymentStatus(invoice.getPayment().getPaymentStatus());
            }
        } else {
            dto.setPaymentMethod("COD");
            dto.setPaymentStatus(PaymentStatus.Pending);
        }

        // Lấy danh sách sản phẩm
        if (invoice.getInvoiceDetails() != null) {
            java.util.List<AdminOrderItemResponeDTO> items = invoice.getInvoiceDetails().stream().map(detail -> {
                AdminOrderItemResponeDTO itemDto = new AdminOrderItemResponeDTO();
                if (detail.getBook() != null) {
                    itemDto.setBId(detail.getBook().getBId());
                    itemDto.setTitle(detail.getBook().getTitle());
                    itemDto.setThumbnail(getBookThumbnailUrl(detail.getBook()));
                }
                itemDto.setOriginalPrice(detail.getUnitPrice());
                itemDto.setQuantity(detail.getQuantity());
                return itemDto;
            }).collect(java.util.stream.Collectors.toList());
            dto.setItems(items);
        }

        return dto;
    }

    public List<AdminOrderResponseDTO> toOrderResponseDTOList(List<Invoice> invoices) {
        if (invoices == null) return Collections.emptyList();
        return invoices.stream().map(this::toOrderResponseDTO).collect(Collectors.toList());
    }


    public AdminUserResponseDTO toUserResponseDTO(User user) {
        if (user == null) return null;
        AdminUserResponseDTO dto = new AdminUserResponseDTO();
        dto.setUid(user.getUid());
        dto.setUsername(user.getUsername());
        dto.setEmail(user.getEmail());
        dto.setPhone(user.getPhone());
        dto.setGender(user.getGender() != null ? user.getGender().name() : null);
        dto.setDob(user.getDob());
        dto.setAvatar(user.getAvatar());
        dto.setStatus(user.getStatus());

        // Lấy tên role đầu tiên (User.roles là Set<Role>)
        if (user.getRoles() != null && !user.getRoles().isEmpty()) {
            dto.setRoleId(user.getRoles().iterator().next().getRoleId());
        }
        return dto;
    }

    public List<AdminUserResponseDTO> toUserResponseDTOList(List<User> users) {
        if (users == null) return Collections.emptyList();
        return users.stream().map(this::toUserResponseDTO).collect(Collectors.toList());
    }

    // =========================================================
    // PROMOTION — parse date từ DTO
    // =========================================================

    /**
     * Parse String "yyyy-MM-dd" → LocalDateTime 00:00.
     * Tập trung tại Mapper thay vì rải rác trong Controller.
     */
    public LocalDateTime parseDate(String dateStr) {
        if (dateStr == null || dateStr.isBlank()) return null;
        try {
            return LocalDateTime.parse(dateStr + "T00:00:00");
        } catch (Exception e) {
            return null;
        }
    }

    private String getBookThumbnailUrl(Book book) {
        if (book == null) return null;
        if (book.getThumbnail() != null) {
            return book.getThumbnail().getSourceImg();
        }
        if (book.getImages() != null && !book.getImages().isEmpty()) {
            for (Image img : book.getImages()) {
                if (img.getIsThumbnail() != null && img.getIsThumbnail() == 1) {
                    return img.getSourceImg();
                }
            }
            return book.getImages().get(0).getSourceImg();
        }
        return null;
    }
}
