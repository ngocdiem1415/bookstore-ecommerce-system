package vn.edu.hcmuaf.fit.bookstore.dto;

import lombok.Data;

@Data
public class BookFilterRequest {
    private String publisher;
    private String category;
    private String firstPrice;
    private String secondPrice;
    private String rating;
    private String sort;
    private String find;
}
