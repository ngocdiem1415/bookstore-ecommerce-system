package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.*;
import java.util.HashSet;
import java.util.Set;

/**
 * AdminPermissionDTO — lưu trữ quyền của user trong session.
 *
 * Mô hình phân quyền Linux (bit):
 *  - 4 (Read):   Được phép xem (GET)
 *  - 6 (4+2):    Được phép xem + thêm/sửa (POST, PUT)
 *  - 7 (4+2+1):  Được phép xem + thêm/sửa + xóa/thực thi (DELETE)
 */
@Getter
@Setter
public class AdminPermissionResponseDTO {
    // true nếu user có ít nhất 1 record trong bảng role_resource (tức là không phải CUSTOMER)
    private boolean canAccessAdmin = false;
    // Set chứa resource_code
    private Set<String> readableResources = new HashSet<>();   // permission >= 4
    private Set<String> writableResources = new HashSet<>();   // permission >= 6
    private Set<String> executableResources = new HashSet<>(); // permission == 7
}
