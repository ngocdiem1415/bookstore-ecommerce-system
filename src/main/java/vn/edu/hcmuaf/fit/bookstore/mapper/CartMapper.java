package vn.edu.hcmuaf.fit.bookstore.mapper;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import vn.edu.hcmuaf.fit.bookstore.dto.response.CartItemResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.response.CartResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.Cart;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItem;
import vn.edu.hcmuaf.fit.bookstore.service.BookService;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@Component
@RequiredArgsConstructor
public class CartMapper {

    private final BookService bookService;

    public CartResponseDTO toResponseDTO(Cart cart) {
        if (cart == null) {
            return null;
        }

        CartResponseDTO dto = new CartResponseDTO();
        dto.setCartId(cart.getCartId());

        if (cart.getUser() != null) {
            dto.setUserId(cart.getUser().getUid());
        }

        List<CartItemResponseDTO> itemDTOs = new ArrayList<>();
        BigDecimal totalCartPrice = BigDecimal.ZERO;

        if (cart.getItems() != null) {
            for (CartItem item : cart.getItems()) {
                CartItemResponseDTO itemDTO = toItemResponseDTO(item);
                if (itemDTO != null) {
                    itemDTOs.add(itemDTO);
                    if (itemDTO.getItemTotalPrice() != null) {
                        totalCartPrice = totalCartPrice.add(itemDTO.getItemTotalPrice());
                    }
                }
            }
        }

        dto.setItems(itemDTOs);
        dto.setTotalPrice(totalCartPrice);

        return dto;
    }

    private CartItemResponseDTO toItemResponseDTO(CartItem item) {
        if (item == null || item.getBook() == null) {
            return null;
        }
        Book book = bookService.mapOtherBean(item.getBook());
        CartItemResponseDTO dto = new CartItemResponseDTO();
        dto.setBookId(book.getBId());
        dto.setBookTitle(book.getTitle());

        if (book.getThumbnail() != null) {
            dto.setThumbnail(book.getThumbnail().getSourceImg());
        }

        dto.setQuantity(item.getQuantity());
        dto.setOriginalPrice(book.getOriginalPrice());

        BigDecimal salePrice = book.getSalePrice() != null ? book.getSalePrice() : book.getOriginalPrice();
        dto.setSalePrice(salePrice);

        if (salePrice != null && item.getQuantity() != null) {
            dto.setItemTotalPrice(salePrice.multiply(BigDecimal.valueOf(item.getQuantity())));
        } else {
            dto.setItemTotalPrice(BigDecimal.ZERO);
        }

        dto.setAddedAt(item.getAddedAt());

        return dto;
    }
}
