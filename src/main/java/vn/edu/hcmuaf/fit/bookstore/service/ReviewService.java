package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Review;
import vn.edu.hcmuaf.fit.bookstore.repository.ReviewRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ReviewService {
    private final ReviewRepository reviewRepository;

    @Transactional(readOnly = true)
    public List<Review> getReviewsForBookCurrent(int bookId) {
        return reviewRepository.getReviewsByBookIdCurrent(bookId);
    }

    @Transactional(readOnly = true)
    public boolean hasReviewedInvoice(Integer userId, Integer invoiceId) {
        return reviewRepository.existsByUser_UidAndInvoiceDetail_Invoice_InvoiceId(userId, invoiceId);
    }

    @Transactional
    public void save(Review review) {
        reviewRepository.save(review);
    }
}