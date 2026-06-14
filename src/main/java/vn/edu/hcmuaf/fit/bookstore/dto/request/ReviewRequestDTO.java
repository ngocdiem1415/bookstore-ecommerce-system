package vn.edu.hcmuaf.fit.bookstore.dto.request;

import lombok.Data;

@Data
public class ReviewRequestDTO {
    private Integer bookId;
    private Integer rating;
    private String comment;
}
