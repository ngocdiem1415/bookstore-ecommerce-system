package vn.edu.hcmuaf.fit.bookstore.controller.auth;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.service.AuthService;
import vn.edu.hcmuaf.fit.bookstore.service.LogService;
import vn.edu.hcmuaf.fit.bookstore.service.LoginStracked.LoginAttemptTracker;
import vn.edu.hcmuaf.fit.bookstore.service.RoleService;
import vn.edu.hcmuaf.fit.bookstore.service.UserService;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class LoginController {
    private final AuthService authService;

    @GetMapping("/login")
    public String showLoginPage() {
        return "user/Login";
    }

    @PostMapping("/login")
    public String handleLogin(@RequestParam("username") String username,
                              @RequestParam("password") String password,
                              HttpServletRequest request,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {

        String ip = request.getRemoteAddr();
        String result = authService.authenticate(username, password, session, ip);
        if ("SUCCESS".equals(result)) {
            List<String> userResources = (List<String>) session.getAttribute("permissions");
            if (userResources != null && !userResources.isEmpty()) {
                return "redirect:/admin/dashboard";
            } else {
                return "redirect:/home";
            }
        } else {
            redirectAttributes.addFlashAttribute("baoloi", result);
            return "redirect:/login";
        }
    }
}