package vn.edu.hcmuaf.fit.bookstore.entity;

/**
 * AdminRole — Enum phân quyền trong trang admin.
 *
 * Tại sao tạo enum riêng thay vì dùng Role entity?
 *  - Role entity lưu trong DB có thể thay đổi tên
 *  - Enum này dùng ở tầng controller/view để check quyền hiển thị
 *  - Tách biệt: Role (DB) vs AdminRole (logic phân quyền UI)
 *
 * SUPER_ADMIN: thấy toàn bộ sidebar kể cả "Quản lí Admin"
 * ADMIN:       ẩn menu "Quản lí Admin", vẫn thấy phần còn lại
 * NONE:        không có quyền → redirect /login
 */
public enum AdminRole {
    SUPER_ADMIN,
    ADMIN,
    NONE;

    /**
     * Resolve AdminRole từ Set<Role> của User.
     * Logic: nếu có role tên "SUPER_ADMIN" → SUPER_ADMIN
     *        nếu có role tên "ADMIN"       → ADMIN
     *        còn lại                       → NONE (không có quyền vào admin)
     *
     * Tên role so sánh KHÔNG phân biệt hoa thường để tránh lỗi typo trong DB.
     */
    public static AdminRole resolve(java.util.Set<Role> roles) {
        if (roles == null || roles.isEmpty()) return NONE;
        for (Role r : roles) {
            if ("SUPER_ADMIN".equalsIgnoreCase(r.getRoleName())) return SUPER_ADMIN;
        }
        for (Role r : roles) {
            if ("ADMIN".equalsIgnoreCase(r.getRoleName())) return ADMIN;
        }
        return NONE;
    }
}
