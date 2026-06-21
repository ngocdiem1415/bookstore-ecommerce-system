package vn.edu.hcmuaf.fit.bookstore.controller.api.admin;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.edu.hcmuaf.fit.bookstore.dto.request.admin.*;
import vn.edu.hcmuaf.fit.bookstore.dto.response.admin.AdminPermissionResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.mapper.AdminMapper;
import vn.edu.hcmuaf.fit.bookstore.service.*;
import vn.edu.hcmuaf.fit.bookstore.repository.RoleRepository;

import java.util.Collections;
import java.util.Map;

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
    private final RoleRepository roleRepository;

    private AdminPermissionResponseDTO getPermissions(HttpSession session) {
        Object obj = session.getAttribute("userSession");
        if (obj == null) return new AdminPermissionResponseDTO();
        User user = (User) obj;
        return adminPermissionService.getPermissions(user.getUid());
    }


    @PostMapping(value = "/products", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<?> createProduct(@ModelAttribute AdminBookRequestDTO dto,
                                           HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.PRODUCT_MGMT.value())) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        }
        try {
            Book book = adminMapper.toBookEntity(dto);
            Book saved = bookService.adminSave(
                    book,
                    dto.getCategoryId(),
                    dto.getPublisherId(),
                    dto.getPromotionId(),
                    dto.getThumbnail(),
                    dto.getImages() != null ? dto.getImages() : Collections.emptyList()
            );
            return ResponseEntity.status(HttpStatus.CREATED).body(Map.of(
                    "message", "Đã thêm sản phẩm",
                    "bookId", saved.getBId(),
                    "redirectUrl", "/admin/products"
            ));
        } catch (Exception e) {
            log.error("createProduct error", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(Map.of(
                    "error", e.getClass().getSimpleName(),
                    "message", e.getMessage() != null ? e.getMessage() : "Server error"
            ));
        }
    }

    @PostMapping(value = "/products/{id}", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<?> updateProductByPost(@PathVariable Integer id,
                                                 @ModelAttribute AdminBookRequestDTO dto,
                                                 HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.PRODUCT_MGMT.value())) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        }

        try {
            Book entity = adminMapper.toBookEntity(dto);
            Book saved = bookService.adminUpdate(
                    id,
                    entity,
                    dto.getCategoryId(),
                    dto.getPublisherId(),
                    dto.getPromotionId(),
                    dto.getThumbnail(),
                    dto.getImages() != null ? dto.getImages() : Collections.emptyList()
            );
            return ResponseEntity.ok(Map.of(
                    "message", "Đã cập nhật thành công",
                    "bookId", saved.getBId(),
                    "redirectUrl", "/admin/products"
            ));
        } catch (Exception e) {
            log.error("lỗi cập nhật sản phẩm id={}", id, e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(Map.of(
                    "error", e.getClass().getSimpleName(),
                    "message", e.getMessage() != null ? e.getMessage() : "Server error"
            ));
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

//    @PatchMapping("/orders/{id}/payment")
//    public ResponseEntity<?> updateOrderPayment(@PathVariable Integer id,
//                                                @RequestBody AdminOrderPaymentRequestDTO dto,
//                                                HttpSession session) {
//        AdminPermissionResponseDTO perms = getPermissions(session);
//        if (!perms.getWritableResources().contains(ResourceCode.ORDER_MGMT.value()))
//            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
//        try {
//            invoiceService.updatePayment(id, dto.getPaymentMethod(), dto.getPaymentStatus());
//            return ResponseEntity.ok(Map.of("message", "Đã cập nhật thanh toán đơn ID=" + id));
//        } catch (Exception e) {
//            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
//        }
//    }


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
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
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
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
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


    @PostMapping("/users")
    public ResponseEntity<?> createUser(@RequestBody AdminUserRequestDTO dto,
                                        HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.USER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            User user = new User();
            user.setUsername(dto.getUsername());
            user.setEmail(dto.getEmail());
            user.setPhone(dto.getPhone());
            if (dto.getPassword() != null && !dto.getPassword().isEmpty()) {
                user.setPassword(userService.hashPassword(dto.getPassword()));
            }
            if (dto.getGender() != null && !dto.getGender().isBlank()) {
                user.setGender(Gender.valueOf(dto.getGender().toLowerCase().trim()));
            }
            user.setDob(dto.getDob());
            user.setStatus(dto.getStatus() != null ? dto.getStatus() : 1);

            // Set User Roles
            if (dto.getRoleIds() != null && dto.getRoleIds().length > 0) {
                for (Long rId : dto.getRoleIds()) {
                    roleRepository.findById(rId.intValue()).ifPresent(role -> {
                        user.getRoles().add(role);
                    });
                }
            } else {
                Role customerRole = roleRepository.findById(4).orElse(null);
                if (customerRole != null) {
                    user.getRoles().add(customerRole);
                }
            }

            User saved = userService.save(user);
            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(Map.of("message", "Đã thêm user: " + dto.getUsername(),
                            "user", adminMapper.toUserResponseDTO(saved)));
        } catch (Exception e) {
            log.error("createUser error", e);
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @PutMapping("/users/{id}")
    public ResponseEntity<?> updateUser(@PathVariable Integer id,
                                        @RequestBody AdminUserRequestDTO dto,
                                        HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.USER_MGMT.value()))
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("error", "Unauthorized"));
        try {
            User user = userService.findById(id);
            if (user == null)
                return ResponseEntity.notFound().build();
            user.setUsername(dto.getUsername());
            user.setEmail(dto.getEmail());
            user.setPhone(dto.getPhone());
            if (dto.getPassword() != null && !dto.getPassword().isEmpty()) {
                user.setPassword(userService.hashPassword(dto.getPassword()));
            }
            if (dto.getGender() != null && !dto.getGender().isBlank()) {
                user.setGender(Gender.valueOf(dto.getGender().toLowerCase().trim()));
            }
            user.setDob(dto.getDob());
            if (dto.getStatus() != null) {
                user.setStatus(dto.getStatus());
            }

            // Update User Roles
            if (dto.getRoleIds() != null) {
                user.getRoles().clear();
                for (Long rId : dto.getRoleIds()) {
                    roleRepository.findById(rId.intValue()).ifPresent(role -> {
                        user.getRoles().add(role);
                    });
                }
            }

            User saved = userService.save(user);
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật user ID=" + id,
                    "user", adminMapper.toUserResponseDTO(saved)));
        } catch (Exception e) {
            log.error("updateUser error id={}", id, e);
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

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


    @PostMapping("/admins")
    public ResponseEntity<?> createAdmin(@RequestBody AdminAdminRequestDTO dto,
                                         HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.ROLE_MGMT.value()))
            return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("error", "Chỉ Admin quản lý Role mới có quyền này"));
        try {
            User admin = new User();
            admin.setUsername(dto.getUsername());
            admin.setEmail(dto.getEmail());
            admin.setPhone(dto.getPhone());
            if (dto.getPassword() != null && !dto.getPassword().isEmpty()) {
                admin.setPassword(userService.hashPassword(dto.getPassword()));
            }
            if (dto.getGender() != null && !dto.getGender().isBlank()) {
                admin.setGender(Gender.valueOf(dto.getGender().toLowerCase().trim()));
            }
            admin.setDob(dto.getDob());
            admin.setStatus(dto.getStatus() != null ? dto.getStatus() : 1);

            // Set Admin Roles
            if (dto.getRoleIds() != null) {
                for (Long rId : dto.getRoleIds()) {
                    roleRepository.findById(rId.intValue()).ifPresent(role -> {
                        admin.getRoles().add(role);
                    });
                }
            }

            User saved = userService.save(admin);
            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(Map.of("message", "Đã thêm admin: " + dto.getUsername(),
                            "admin", adminMapper.toUserResponseDTO(saved)));
        } catch (Exception e) {
            log.error("createAdmin error", e);
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }

    @PutMapping("/admins/{id}")
    public ResponseEntity<?> updateAdmin(@PathVariable Integer id,
                                         @RequestBody AdminAdminRequestDTO dto,
                                         HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.getWritableResources().contains(ResourceCode.ROLE_MGMT.value()))
            return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("error", "Chỉ Admin quản lý Role mới có quyền này"));
        try {
            User admin = userService.findById(id);
            if (admin == null)
                return ResponseEntity.notFound().build();
            admin.setUsername(dto.getUsername());
            admin.setEmail(dto.getEmail());
            admin.setPhone(dto.getPhone());
            if (dto.getPassword() != null && !dto.getPassword().isEmpty()) {
                admin.setPassword(userService.hashPassword(dto.getPassword()));
            }
            if (dto.getGender() != null && !dto.getGender().isBlank()) {
                admin.setGender(Gender.valueOf(dto.getGender().toLowerCase().trim()));
            }
            admin.setDob(dto.getDob());
            if (dto.getStatus() != null) {
                admin.setStatus(dto.getStatus());
            }

            // Update Admin Roles
            if (dto.getRoleIds() != null) {
                admin.getRoles().clear();
                for (Long rId : dto.getRoleIds()) {
                    roleRepository.findById(rId.intValue()).ifPresent(role -> {
                        admin.getRoles().add(role);
                    });
                }
            }

            User saved = userService.save(admin);
            return ResponseEntity.ok(Map.of("message", "Đã cập nhật admin ID=" + id,
                    "admin", adminMapper.toUserResponseDTO(saved)));
        } catch (Exception e) {
            log.error("updateAdmin error id={}", id, e);
            return ResponseEntity.internalServerError().body(Map.of("error", e.getMessage()));
        }
    }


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
