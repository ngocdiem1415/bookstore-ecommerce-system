package vn.edu.hcmuaf.fit.bookstore.controller.api;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.edu.hcmuaf.fit.bookstore.dto.request.ReviewRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.InvoiceRepository;
import vn.edu.hcmuaf.fit.bookstore.service.ReviewService;

import java.time.LocalDateTime;
import java.util.List;

@RestController
@RequiredArgsConstructor
public class ReviewApiController {

    private final InvoiceRepository invoiceRepository;
    private final BookRepository bookRepository;
    private final ReviewService reviewService;

    @PostMapping("/submitReview")
    public ResponseEntity<?> submitReview(
            @RequestParam("invoiceId") Integer invoiceId,
            @RequestParam(value = "action", required = false) String action,
            @RequestBody List<ReviewRequestDTO> reviewRequests,
            HttpSession session) {

        User user = (User) session.getAttribute("userSession");
        if (user == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("Unauthorized");
        }

        Invoice invoice = invoiceRepository.findById(invoiceId).orElse(null);
        if (invoice == null || !invoice.getUser().getUid().equals(user.getUid())) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body("Invoice not found or unauthorized");
        }

        if (invoice.getStatus() != OrderStatus.Completed) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Invoice is not completed");
        }

        // Check if already reviewed
        boolean hasReviewed = reviewService.hasReviewedInvoice(user.getUid(), invoiceId);
        if (hasReviewed) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Invoice already reviewed");
        }

        // Create reviews
        for (ReviewRequestDTO request : reviewRequests) {
            Book book = bookRepository.findById(request.getBookId()).orElse(null);
            if (book == null) {
                return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Book not found: " + request.getBookId());
            }

            Review review = new Review();
            review.setInvoiceId(invoiceId);
            review.setBook(book);
            review.setUser(user);
            review.setRating(request.getRating());
            review.setComment(request.getComment());
            review.setReviewDate(LocalDateTime.now());
            
            reviewService.save(review);
        }

        return ResponseEntity.ok("Reviews submitted successfully");
    }
}
