package vn.edu.hcmuaf.fit.bookstore.controller.auth;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.service.AuthService;
import vn.edu.hcmuaf.fit.bookstore.service.RoleService;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class LoginController {
    private final AuthService authService;
    private final RoleService roleService;


    @GetMapping("/login")
    public String showLoginPage() {
        return "user/login";
    }

    @PostMapping("/login")
    public String handleLogin(@RequestParam("username") String username,
                              @RequestParam("password") String password,
                              HttpServletRequest request,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {

        String ip = request.getRemoteAddr();
        String sessionId = session.getId();
        try {
            User user = authService.authenticate(username, password, sessionId, ip);

            session.setAttribute("userSession", user);
            List<Integer> permissions = roleService.getPermissionByUserId(user.getUid());
            session.setAttribute("permissions", permissions);

            // Phân quyền chuyển trang
            if (permissions != null && !permissions.isEmpty()) {
                return "redirect:/admin/dashboard";
            } else {
                return "redirect:/home";
            }
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("baoloi", e.getMessage());
            return "redirect:/login";
        }
    }
}