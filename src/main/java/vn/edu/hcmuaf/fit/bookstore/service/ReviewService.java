package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import vn.edu.hcmuaf.fit.bookstore.entity.Review;
import vn.edu.hcmuaf.fit.bookstore.repository.ReviewRepository;

@Service
@RequiredArgsConstructor
public class ReviewService {
    private final ReviewRepository reviewRepository;

    public Review getReviewsForBookCurrent(int bookId) {
        return reviewRepository.getReviewsByBookIdCurrent(bookId);
    }
}