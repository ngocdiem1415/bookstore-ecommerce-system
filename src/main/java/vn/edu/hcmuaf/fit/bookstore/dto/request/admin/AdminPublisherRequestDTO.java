package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class AdminPublisherRequestDTO {
    private String publisherName;
    private String phone;
    private String address;
}
