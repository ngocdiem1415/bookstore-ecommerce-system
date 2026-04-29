package vn.edu.hcmuaf.fit.bookstore.dto.request;

import lombok.Data;

@Data
public class BookFilterRequestDTO {
    private String publisher;
    private String category;
    private String firstPrice;
    private String secondPrice;
    private String rating;
    private String sort;
    private String find;

    public Integer getPublisherAsInt() {
        return parseInteger(this.publisher);
    }

    public Integer getCategoryAsInt() {
        return parseInteger(this.category);
    }

    public Integer getFirstPriceAsInt() {
        return parseInteger(this.firstPrice);
    }

    public Integer getSecondPriceAsInt() {
        return parseInteger(this.secondPrice);
    }

    public Integer getRatingAsInt() {
        return parseInteger(this.rating);
    }

    public String getSortAsString() {
        return (this.sort != null && !this.sort.trim().isEmpty()) ? this.sort : "-1";
    }

    private Integer parseInteger(String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
