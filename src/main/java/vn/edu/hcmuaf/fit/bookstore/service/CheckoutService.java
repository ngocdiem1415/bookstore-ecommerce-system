package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.dto.request.CheckoutProcessRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.response.CheckoutItemDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.response.CheckoutViewDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.Cart;
import vn.edu.hcmuaf.fit.bookstore.entity.cart.CartItem;
import vn.edu.hcmuaf.fit.bookstore.mapper.CheckoutMapper;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.CartItemRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.CartRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceDetailRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.PaymentRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
@Slf4j
public class CheckoutService {
    private final CartService cartService;
    private final InvoiceRepository invoiceRepository;
    private final InvoiceDetailRepository invoiceDetailRepository;
    private final PaymentRepository paymentRepository;
    private final BookRepository bookRepository;
    private final CheckoutMapper checkoutMapper;
    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;


    public CheckoutViewDTO getCheckoutView(User user, List<Integer> selectedVariants) {
        Cart cart = cartService.getCartByUser(user);
        CheckoutViewDTO checkoutView = checkoutMapper.toCheckoutViewDTO(cart, selectedVariants);

        if (checkoutView == null || checkoutView.getItems().isEmpty()) {
            throw new IllegalStateException("Không có sản phẩm hợp lệ để thanh toán");
        }

        return checkoutView;
    }

    @Transactional
    public Integer processCheckout(User user, List<Integer> selectedVariants, CheckoutProcessRequestDTO request) {
        Cart cart = cartService.getCartByUser(user);
        List<CartItem> selectedItems = new ArrayList<>();
        BigDecimal totalAmount = BigDecimal.ZERO;

        for (Integer bid : selectedVariants) {
            for (CartItem item : cart.getItems()) {
                if (item.getBook() != null && item.getBook().getBId() == bid.intValue()) {
                    selectedItems.add(item);
                    BigDecimal price = item.getBook().getSalePrice() != null ? item.getBook().getSalePrice() : item.getBook().getOriginalPrice();
                    totalAmount = totalAmount.add(price.multiply(BigDecimal.valueOf(item.getQuantity())));
                    break;
                }
            }
        }

        if (selectedItems.isEmpty()) {
            throw new IllegalArgumentException("Sản phẩm không hợp lệ hoặc không có trong giỏ hàng");
        }

        BigDecimal shippingFee = request.getShippingFee() != null ? request.getShippingFee() : BigDecimal.valueOf(30000);

        Invoice invoice = new Invoice();
        invoice.setUser(user);
        invoice.setRecipientName(request.getRecipientName());
        invoice.setRecipientPhone(request.getRecipientPhone());
        invoice.setAddress(request.getAddress());
        invoice.setOrderDate(LocalDateTime.now());
        invoice.setStatus(OrderStatus.Pending);
        invoice.setShippingFee(shippingFee);
        invoice = invoiceRepository.save(invoice);

        for (CartItem item : selectedItems) {
            Book book = item.getBook();
            if (book.getStockQuantity() == null || book.getStockQuantity() < item.getQuantity()) {
                throw new IllegalArgumentException("Sách " + book.getTitle() + " không đủ số lượng trong kho.");
            }

            book.setStockQuantity(book.getStockQuantity() - item.getQuantity());
            book.setSoldQuantity((book.getSoldQuantity() == null ? 0 : book.getSoldQuantity()) + item.getQuantity());
            bookRepository.save(book);

            InvoiceDetail detail = new InvoiceDetail();
            InvoiceDetailId detailId = new InvoiceDetailId(invoice.getInvoiceId(), book.getBId());
            detail.setId(detailId);
            detail.setInvoice(invoice);
            detail.setBook(book);
            detail.setQuantity(item.getQuantity());
            BigDecimal price = item.getBook().getSalePrice() != null ? item.getBook().getSalePrice() : item.getBook().getOriginalPrice();
            detail.setUnitPrice(price);
            invoiceDetailRepository.save(detail);

        }
        boolean isCod = "COD".equals(request.getPaymentMethod());
        if (isCod) {
            log.info("Checkout completed with COD invoiceId={}, userId={}, removeCartItems=true", invoice.getInvoiceId(), user.getUid());
            removeSelectedItemsFromCart(cart, selectedItems);
        } else {
            log.info("Checkout created VNPay invoiceId={}, userId={}, removeCartItems=false", invoice.getInvoiceId(), user.getUid());
        }

        Payment payment = new Payment();
        payment.setInvoice(invoice);
        payment.setAmount(totalAmount.add(shippingFee));
        payment.setPaymentDate(LocalDateTime.now());
        payment.setPaymentMethod(isCod ? 1 : 2);
        payment.setPaymentStatus(PaymentStatus.Pending);
        paymentRepository.save(payment);

        return invoice.getInvoiceId();
    }

    private void removeSelectedItemsFromCart(Cart cart, List<CartItem> selectedItems) {
        for (CartItem item : selectedItems) {
            cart.getItems().remove(item);
            cartItemRepository.delete(item);
        }
        cartRepository.save(cart);
    }
}
