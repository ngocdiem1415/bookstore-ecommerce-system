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

        if (book.getCategory() != null) {
            dto.setCategoryId(book.getCategory().getCategoryId());
            dto.setCategoryName(book.getCategory().getCategoryName());
        }

        if (book.getPublisher() != null) {
            dto.setPublisherId(book.getPublisher().getPId());
            dto.setPublisherName(book.getPublisher().getPName());
        }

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

        dto.setThumbnail(getBookThumbnailUrl(book));

        if (book.getImages() != null) {
            dto.setImages(book.getImages().stream()
                    .filter(img -> img.getIsThumbnail() == null || img.getIsThumbnail() == 0)
                    .map(Image::getSourceImg)
                    .collect(Collectors.toList()));
        }

        return dto;
    }

    public List<AdminBookResponseDTO> toBookResponseDTOList(List<Book> books) {
        if (books == null) return Collections.emptyList();
        return books.stream().map(this::toBookResponseDTO).collect(Collectors.toList());
    }


    public AdminOrderResponseDTO toOrderResponseDTO(Invoice invoice) {
        if (invoice == null) return null;
        AdminOrderResponseDTO dto = new AdminOrderResponseDTO();
        dto.setInvoiceId(invoice.getInvoiceId());
        dto.setRecipientName(invoice.getRecipientName());
        dto.setRecipientPhone(invoice.getRecipientPhone());
        dto.setAddress(invoice.getAddress());
        dto.setOrderDate(invoice.getOrderDate());
        dto.setShippingFee(invoice.getShippingFee());

        if (invoice.getStatus() != null)
            dto.setStatus(invoice.getStatus().name());

        if (invoice.getInvoiceDetails() != null) {
            BigDecimal total = invoice.getInvoiceDetails().stream()
                    .map(d -> d.getUnitPrice().multiply(BigDecimal.valueOf(d.getQuantity())))
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
            dto.setTotalAmount(total.add(invoice.getShippingFee() != null
                    ? invoice.getShippingFee() : BigDecimal.ZERO));
        }

        if (invoice.getUser() != null) {
            dto.setUserId(invoice.getUser().getUid());
            dto.setUsername(invoice.getUser().getUsername());
        }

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
