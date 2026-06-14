package vn.edu.hcmuaf.fit.bookstore.controller.admin;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import vn.edu.hcmuaf.fit.bookstore.dto.response.admin.AdminPermissionResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.mapper.AdminMapper;
import vn.edu.hcmuaf.fit.bookstore.service.*;

import java.util.List;

@Controller
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminViewController {
    private final BookService bookService;
    private final InvoiceService invoiceService;
    private final CategoryService categoryService;
    private final PublisherService publisherService;
    private final PromotionService promotionService;
    private final UserService userService;
    private final AdminMapper adminMapper;
    private final AdminPermissionService adminPermissionService;
    private final PaymentService paymentService;
    private final LogService logService;

    private AdminPermissionResponseDTO getPermissions(HttpSession session) {
        Object obj = session.getAttribute("userSession");
        if (obj == null) return new AdminPermissionResponseDTO();
        User user = (User) obj;
        return adminPermissionService.getPermissions(user.getUid());
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model, HttpServletRequest request, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";

        String ip = request.getRemoteAddr();
        User admin = (User) session.getAttribute("userSession");

        List<Invoice> orders = invoiceService.findAllForAdmin();
        int totalNewOrderInDay = orders.size();
        int totalUInDay = userService.getTotalUserInDay();
        int totalPaymentInDay = paymentService.getTotalAmountInDay();
        List<Integer> listYear = invoiceService.getListYear();

        Log log = new Log(admin.getUid(), session.getId(), ip, LogLevel.INFO, "dashboard", "VIEW_DASHBOARD", false, "{}", "{\"admin\": \"" + admin.getUsername() + "\"}");
        logService.insert(log);

        model.addAttribute("perms", perms);
        model.addAttribute("totalNewOrder", totalNewOrderInDay);
        model.addAttribute("totalU", totalUInDay);
        model.addAttribute("orders", orders);
        model.addAttribute("totalPayment", totalPaymentInDay);
        model.addAttribute("recentOrders", adminMapper.toOrderResponseDTOList(invoiceService.findRecentOrders()));
        request.setAttribute("listYear", listYear);
        return "admin/dashboard";
    }


    @GetMapping("/products")
    public String listProducts(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getReadableResources().contains(ResourceCode.PRODUCT_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("books", adminMapper.toBookResponseDTOList(bookService.findAllForAdmin()));
        return "admin/product/list";
    }

    @GetMapping("/products/add")
    public String addProductForm(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getWritableResources().contains(ResourceCode.PRODUCT_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("publishers", publisherService.findAll());
        model.addAttribute("promotions", promotionService.findAll());
        return "admin/product/add";
    }

    @GetMapping("/products/{id}/edit")
    public String editProductForm(@PathVariable Integer id, Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getWritableResources().contains(ResourceCode.PRODUCT_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("book", adminMapper.toBookResponseDTO(bookService.findByIdForAdmin(id)));
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("publishers", publisherService.findAll());
        model.addAttribute("promotions", promotionService.findAll());
        return "admin/product/edit";
    }

    @GetMapping("/users")
    public String listUsers(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);

        if (!perms.isCanAccessAdmin())
            return "redirect:/login";

        if (!perms.getReadableResources().contains(ResourceCode.USER_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        User currentUser = (User) session.getAttribute("userSession");

        List<User> users = userService.findAll();

        if (currentUser != null) {
            users = users.stream()
                    .filter(u -> u.getUid() != currentUser.getUid())
                    .toList();
        }

        model.addAttribute("perms", perms);
        model.addAttribute("users",
                adminMapper.toUserResponseDTOList(users));

        return "admin/user/list";
    }

    @GetMapping("/users/add")
    public String addUserForm(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getWritableResources().contains(ResourceCode.USER_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        return "admin/user/add";
    }

    @GetMapping("/users/{id}/edit")
    public String editUserForm(@PathVariable Integer id, Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getWritableResources().contains(ResourceCode.USER_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("user", adminMapper.toUserResponseDTO(userService.findById(id)));
        return "admin/user/edit";
    }

    @GetMapping("/orders")
    public String listOrders(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getReadableResources().contains(ResourceCode.ORDER_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("orders", adminMapper.toOrderResponseDTOList(invoiceService.findAllForAdmin()));
        return "admin/order/list";
    }

    @GetMapping("/orders/{id}/edit")
    public String editOrderForm(@PathVariable Integer id, Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getWritableResources().contains(ResourceCode.ORDER_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        Invoice order = invoiceService.findById(id);

        List<OrderStatus> availableStatuses;

        if (order.getStatus() == OrderStatus.Pending) {
            availableStatuses = List.of(
                    OrderStatus.Pending,
                    OrderStatus.Shipping,
                    OrderStatus.Cancelled
            );
        } else if (order.getStatus() == OrderStatus.Cancelled) {
            availableStatuses = List.of(
                    OrderStatus.Cancelled
            );
        } else if (order.getStatus() == OrderStatus.Shipping) {
            availableStatuses = List.of(
                    OrderStatus.Shipping,
                    OrderStatus.Completed
            );
        } else { // Completed
            availableStatuses = List.of(
                    OrderStatus.Completed
            );
        }
        model.addAttribute("perms", perms);
        model.addAttribute("order", adminMapper.toOrderResponseDTO(order));
        model.addAttribute("availableStatuses", availableStatuses);
        return "admin/order/edit";
    }

    @GetMapping("/categories")
    public String listCategories(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getReadableResources().contains(ResourceCode.CATEGORY_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("categories", categoryService.listCategorySortByUpdateASC());
        return "admin/category/list";
    }

    @GetMapping("/suppliers")
    public String listSuppliers(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getReadableResources().contains(ResourceCode.PUBLISHER_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("suppliers", publisherService.findAll());
        return "admin/supplier/list";
    }

    @GetMapping("/discounts")
    public String listDiscounts(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getReadableResources().contains(ResourceCode.PROMOTION_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("discounts", promotionService.findAll());
        return "admin/discount/list";
    }

    @GetMapping("/admins")
    public String listAdmins(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        // Chỉ ai có quyền ROLE_MGMT mới được quản lý admin
        if (!perms.getReadableResources().contains(ResourceCode.ROLE_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("admins", adminMapper.toUserResponseDTOList(userService.findAllAdmins()));
        return "admin/admin-mgmt/list";
    }

    @GetMapping("/admins/add")
    public String addAdminForm(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getWritableResources().contains(ResourceCode.ROLE_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        return "admin/admin-mgmt/add";
    }

    @GetMapping("/admins/{id}/edit")
    public String editAdminForm(@PathVariable Integer id, Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        if (!perms.getWritableResources().contains(ResourceCode.ROLE_MGMT.value()))
            return "redirect:/admin/dashboard?error=forbidden";

        model.addAttribute("perms", perms);
        model.addAttribute("admin", adminMapper.toUserResponseDTO(userService.findById(id)));
        return "admin/admin-mgmt/edit";
    }

    @GetMapping("/settings")
    public String settings(Model model, HttpSession session) {
        AdminPermissionResponseDTO perms = getPermissions(session);
        if (!perms.isCanAccessAdmin()) return "redirect:/login";
        model.addAttribute("perms", perms);
        return "admin/settings";
    }
}

