package vn.edu.hcmuaf.fit.bookstore.mapper;

import org.springframework.stereotype.Component;
import vn.edu.hcmuaf.fit.bookstore.dto.response.BookFilterResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;

@Component
public class BookMapper {

    public BookFilterResponseDTO toFilterResponseDTO(Book book) {
        if (book == null) {
            return null;
        }

        BookFilterResponseDTO dto = new BookFilterResponseDTO();
        dto.setBId(book.getBId());
        dto.setTitle(book.getTitle());

        if (book.getThumbnail() != null) {
            dto.setThumbnail(book.getThumbnail().getSourceImg());
        }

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
