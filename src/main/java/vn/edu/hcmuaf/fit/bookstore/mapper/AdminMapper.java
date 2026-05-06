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

    // =========================================================
    // BOOK
    // =========================================================

    /**
     * AdminBookRequestDTO → Book entity (để save/update).
     *
     * Chú ý: KHÔNG set category/publisher/promotion ở đây
     * vì cần query DB để lấy entity con. Service sẽ tự gán.
     */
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
        if (book.getCategory() != null)
            dto.setCategoryName(book.getCategory().getCategoryName());

        // Lấy tên NXB (pName theo entity Publisher.java)
        if (book.getPublisher() != null)
            dto.setPublisherName(book.getPublisher().getPName());

        // Lấy CTKM
        if (book.getPromotion() != null) {
            dto.setPromotionName(book.getPromotion().getPromotionName());
            dto.setDiscountPercent(book.getPromotion().getDiscount() * 100); // 0.30 → 30.0
        }

        // Lấy URL thumbnail (@Transient — đã được set bởi BookService.findAllForAdmin)
        if (book.getThumbnail() != null)
            dto.setThumbnail(book.getThumbnail().getSourceImg());

        return dto;
    }

    /** Danh sách Book → Danh sách AdminBookResponseDTO */
    public List<AdminBookResponseDTO> toBookResponseDTOList(List<Book> books) {
        if (books == null) return Collections.emptyList();
        return books.stream().map(this::toBookResponseDTO).collect(Collectors.toList());
    }

    // =========================================================
    // ORDER
    // =========================================================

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

        return dto;
    }

    public List<AdminOrderResponseDTO> toOrderResponseDTOList(List<Invoice> invoices) {
        if (invoices == null) return Collections.emptyList();
        return invoices.stream().map(this::toOrderResponseDTO).collect(Collectors.toList());
    }


    /**
     * User entity → AdminUserResponseDTO.
     * TUYỆT ĐỐI không expose: password, verificationCode
     */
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
}
