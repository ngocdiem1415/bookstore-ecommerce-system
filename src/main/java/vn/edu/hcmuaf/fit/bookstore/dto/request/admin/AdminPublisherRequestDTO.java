package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

/**
 * AdminPublisherRequestDTO — input tạo/sửa nhà xuất bản.
 * Mapping sang entity Publisher:
 *   publisherName → pName
 *   phone         → pPhone
 *   address       → pAddress
 */
@Getter
@Setter
public class AdminPublisherRequestDTO {
    private String publisherName;
    private String phone;
    private String address;
}
