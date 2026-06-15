package vn.edu.hcmuaf.fit.bookstore.mapper;

import org.springframework.stereotype.Component;
import vn.edu.hcmuaf.fit.bookstore.dto.response.CheckoutItemDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.response.CheckoutViewDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.Cart;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItem;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@Component
public class CheckoutMapper {

    public CheckoutViewDTO toCheckoutViewDTO(Cart cart, List<Integer> selectedVariants) {
        if (cart == null || cart.getItems() == null || selectedVariants == null) {
            return null;
        }

        List<CheckoutItemDTO> items = new ArrayList<>();
        BigDecimal totalPrice = BigDecimal.ZERO;
        int totalQuantity = 0;

        for (Integer bid : selectedVariants) {
            for (CartItem item : cart.getItems()) {
                if (item.getBook() != null && item.getBook().getBId() == bid.intValue()) {
                    BigDecimal unitPrice = item.getBook().getSalePrice() != null
                            ? item.getBook().getSalePrice()
                            : item.getBook().getOriginalPrice();

                    int quantity = item.getQuantity() != null ? item.getQuantity() : 0;
                    BigDecimal itemTotal = unitPrice.multiply(BigDecimal.valueOf(quantity));

                    Integer promotionId = item.getBook().getPromotion() != null ? item.getBook().getPromotion().getPromotionId() : 0;

                    String thumbnail = "/img/product_imgs/default_image.png";
                    if (item.getBook().getThumbnail() != null && item.getBook().getThumbnail().getSourceImg() != null) {
                        thumbnail = item.getBook().getThumbnail().getSourceImg();
                    }

                    items.add(CheckoutItemDTO.builder()
                            .bookId(item.getBook().getBId())
                            .bookTitle(item.getBook().getTitle())
                            .thumbnailUrl(thumbnail)
                            .unitPrice(unitPrice)
                            .originalPrice(item.getBook().getOriginalPrice())
                            .quantity(quantity)
                            .promotionId(promotionId)
                            .itemTotal(itemTotal)
                            .build());

                    totalPrice = totalPrice.add(itemTotal);
                    totalQuantity += quantity;
                    break;
                }
            }
        }

        // Return null if NO matching items found (Will be caught by Service)
        if (items.isEmpty()) {
            return null;
        }

        return CheckoutViewDTO.builder()
                .items(items)
                .totalQuantity(totalQuantity)
                .totalPrice(totalPrice)
                .build();
    }
}
