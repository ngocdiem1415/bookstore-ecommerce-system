package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

/** PATCH /api/admin/orders/{id}/status — body: {"status": "SHIPPING"} */
@Getter
@Setter
public class AdminOrderStatusRequestDTO {
    private String status; // Pending | Shipping | Completed | Cancelled
}
