package vn.edu.hcmuaf.fit.bookstore.controller.api.admin;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.edu.hcmuaf.fit.bookstore.dto.request.admin.*;
import vn.edu.hcmuaf.fit.bookstore.dto.response.admin.AdminPermissionResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.mapper.AdminMapper;
import vn.edu.hcmuaf.fit.bookstore.service.*;

import java.util.Collections;
import java.util.Map;

/**
 * AdminRestController — REST API Admin: trả JSON, nhận fetch() từ JS.
 *
 * THAY ĐỔI:
 * 1. Sử dụng AdminPermissionService để kiểm tra quyền thực thi từng hành động:
 *    - POST / PUT / PATCH: Yêu cầu quyền WRITE (có chứa bit 2)
 *    - DELETE: Yêu cầu quyền EXECUTE (có chứa bit 1)
 */
@Slf4j
@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
public class AdminRestController {

    private final BookService bookService;
    private final InvoiceService invoiceService;
    private final CategoryService categoryService;
    private final PublisherService publisherService;
    private final PromotionService promotionService;
    private final UserService userService;
    private final AdminMapper adminMapper;
    private final AdminPermissionService adminPermissionService;

    private AdminPermissionResponseDTO getPermissions(HttpSession session) {
        Object obj = session.getAttribute("userSession");
        if (obj == null) return new AdminPermissionResponseDTO();
        User user = (User) obj;
        return adminPermissionService.getPermissions(user.getUid());
    }


    @PostMapping(value = "/products", consumes = "multipart/form-data")
    public ResponseEntity<?> createProduct(@ModelAttribute AdminBookRequestDTO dto,
                                           HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.PRODUCT_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));

        try {
            Book book = adminMapper.toBookEntity(dto);
            Book saved = bookService.adminSave(book,
                    dto.getCategoryId(), dto.getPublisherId(), dto.getPromotionId(),
                    dto.getThumbnail(),
                    dto.getImages() != null ? dto.getImages() : Collections.emptyList());
            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(Map.of("message", "Đã thêm sản phẩm",
                            "book", adminMapper.toBookResponseDTO(saved)));
        } catch (Exception e) {
            log.error("createProduct error", e);
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @PutMapping(value = "/products/{id}", consumes = "multipart/form-data")
    public ResponseEntity<?> updateProduct(@PathVariable Integer id,
                                           @ModelAttribute AdminBookRequestDTO dto,
                                           HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.PRODUCT_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));

        try {
            Book entity = adminMapper.toBookEntity(dto);
            Book saved = bookService.adminUpdate(id, entity,
                    dto.getCategoryId(), dto.getPublisherId(), dto.getPromotionId(),
                    dto.getThumbnail(),
                    dto.getImages() != null ? dto.getImages() : Collections.emptyList());
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật sản phẩm ID=" + id,
                    "book", adminMapper.toBookResponseDTO(saved)));
        } catch (Exception e) {
            log.error("updateProduct error id={}", id, e);
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @DeleteMapping("/products/{id}")
    public ResponseEntity<?> deleteProduct(@PathVariable Integer id, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getExecutableResources().contains(ResourceCode.PRODUCT_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            bookService.adminDelete(id);
            return ResponseEntity.ok(Map.of("message", "Đã xóa sản phẩm ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    // =========================================================
    // ORDERS — /api/admin/orders
    // =========================================================

    @PatchMapping("/orders/{id}/status")
    public ResponseEntity<?> updateOrderStatus(@PathVariable Integer id,
                                               @RequestBody AdminOrderStatusRequestDTO dto,
                                               HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.ORDER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            invoiceService.updateStatus(id, dto.getStatus());
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật trạng thái đơn ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    @PatchMapping("/orders/{id}/payment")
    public ResponseEntity<?> updateOrderPayment(@PathVariable Integer id,
                                                @RequestBody AdminOrderPaymentRequestDTO dto,
                                                HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.ORDER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            invoiceService.updatePayment(id, dto.getPaymentMethod(), dto.getPaymentStatus());
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật thanh toán đơn ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    // =========================================================
    // CATEGORIES — /api/admin/categories
    // =========================================================

    @PostMapping("/categories")
    public ResponseEntity<?> createCategory(@RequestBody AdminCategoryRequestDTO dto,
                                            HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.CATEGORY_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            categoryService.create(dto.getCategoryName());
            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(Map.of("message", "Đã thêm danh mục: " + dto.getCategoryName()));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    @PutMapping("/categories/{id}")
    public ResponseEntity<?> updateCategory(@PathVariable Integer id,
                                            @RequestBody AdminCategoryRequestDTO dto,
                                            HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.CATEGORY_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            categoryService.update(id, dto.getCategoryName());
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật danh mục ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @DeleteMapping("/categories/{id}")
    public ResponseEntity<?> deleteCategory(@PathVariable Integer id, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getExecutableResources().contains(ResourceCode.CATEGORY_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            categoryService.delete(id);
            return ResponseEntity.ok(Map.of("message", "Đã xóa danh mục ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    // =========================================================
    // SUPPLIERS — /api/admin/suppliers
    // =========================================================

    @PostMapping("/suppliers")
    public ResponseEntity<?> createSupplier(@RequestBody AdminPublisherRequestDTO dto,
                                            HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.PUBLISHER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            publisherService.create(dto.getPublisherName(), dto.getPhone(), dto.getAddress());
            return ResponseEntity.status(HttpStatus.CREATED).body(Map.of("message", "Đã thêm NXB"));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @PutMapping("/suppliers/{id}")
    public ResponseEntity<?> updateSupplier(@PathVariable Integer id,
                                            @RequestBody AdminPublisherRequestDTO dto,
                                            HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.PUBLISHER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            publisherService.update(id, dto.getPublisherName(), dto.getPhone(), dto.getAddress());
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật NXB ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @DeleteMapping("/suppliers/{id}")
    public ResponseEntity<?> deleteSupplier(@PathVariable Integer id, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getExecutableResources().contains(ResourceCode.PUBLISHER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            publisherService.delete(id);
            return ResponseEntity.ok(Map.of("message", "Đã xóa NXB ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    // =========================================================
    // DISCOUNTS — /api/admin/discounts
    // =========================================================

    @PostMapping("/discounts")
    public ResponseEntity<?> createDiscount(@RequestBody AdminPromotionRequestDTO dto,
                                            HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.PROMOTION_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            promotionService.create(
                    dto.getPromotionName(), dto.getDiscountValue(),
                    adminMapper.parseDate(dto.getStartDate()),
                    adminMapper.parseDate(dto.getEndDate()));
            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(Map.of("message", "Đã thêm CTKM: " + dto.getPromotionName()));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @PutMapping("/discounts/{id}")
    public ResponseEntity<?> updateDiscount(@PathVariable Integer id,
                                            @RequestBody AdminPromotionRequestDTO dto,
                                            HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.PROMOTION_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            promotionService.update(id,
                    dto.getPromotionName(), dto.getDiscountValue(),
                    adminMapper.parseDate(dto.getStartDate()),
                    adminMapper.parseDate(dto.getEndDate()));
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật CTKM ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @DeleteMapping("/discounts/{id}")
    public ResponseEntity<?> deleteDiscount(@PathVariable Integer id, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getExecutableResources().contains(ResourceCode.PROMOTION_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            promotionService.delete(id);
            return ResponseEntity.ok(Map.of("message", "Đã xóa CTKM ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    // =========================================================
    // USERS — /api/admin/users
    // =========================================================

    @DeleteMapping("/users/{id}")
    public ResponseEntity<?> deleteUser(@PathVariable Integer id, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getExecutableResources().contains(ResourceCode.USER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            userService.deleteById(id);
            return ResponseEntity.ok(Map.of("message", "Đã xóa user ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @PatchMapping("/users/{id}/status")
    public ResponseEntity<?> updateUserStatus(@PathVariable Integer id,
                                              @RequestBody Map<String, Integer> body,
                                              HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.USER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            userService.updateStatus(id, body.get("status"));
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật trạng thái user ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    // =========================================================
    // ADMINS — CHỈ SUPER_ADMIN mới được dùng
    // =========================================================

    @DeleteMapping("/admins/{id}")
    public ResponseEntity<?> deleteAdmin(@PathVariable Integer id, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getExecutableResources().contains(ResourceCode.ROLE_MGMT.value()))
            return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("error", "Chỉ Admin quản lý Role mới có quyền này"));
        try {
            userService.deleteById(id);
            return ResponseEntity.ok(Map.of("message", "Đã xóa admin ID=" + id));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }
}
