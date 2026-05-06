package vn.edu.hcmuaf.fit.bookstore.entity;

/**
 * ResourceCode — Enum khớp chính xác với cột resource_code trong bảng `resource` (DB).
 *
 * Data mẫu từ DB:
 *   1 = USER_MGMT       → Quản lý người dùng
 *   2 = PRODUCT_MGMT    → Quản lý sản phẩm
 *   3 = ORDER_MGMT      → Quản lý đơn hàng
 *   4 = CATEGORY_MGMT   → Quản lý danh mục
 *   5 = STOCK_MGMT      → Quản lý kho
 *   6 = PROMOTION_MGMT  → Quản lý khuyến mãi
 *   7 = PUBLISHER_MGMT  → Quản lý nhà sản xuất
 *   8 = ROLE_MGMT       → Quản lý vai trò (chỉ ADMIN mới có)
 */
public enum ResourceCode {
    USER_MGMT,
    PRODUCT_MGMT,
    ORDER_MGMT,
    CATEGORY_MGMT,
    STOCK_MGMT,
    PROMOTION_MGMT,
    PUBLISHER_MGMT,
    ROLE_MGMT;

    public String value() {
        return this.name(); // trả về đúng string khớp DB: "USER_MGMT", "PRODUCT_MGMT"...
    }
}
