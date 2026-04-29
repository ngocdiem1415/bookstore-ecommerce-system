package vn.edu.hcmuaf.fit.bookstore.controller.auth;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.service.LogService;

@Controller
@RequiredArgsConstructor
public class LogoutController {
    private final LogService logService;

    @GetMapping("/logout")
    public String logout(HttpSession session, HttpServletRequest request) {
        String sessionId = session.getId();
        String ip = request.getRemoteAddr();
        User user = (User) session.getAttribute("userSession");
        if (user != null) {
            Log log = new Log(
                    user.getUid(),
                    sessionId,
                    ip,
                    LogLevel.INFO,
                    "logout",
                    "LOGOUT_SUCCESS",
                    false,
                    "{}",
                    "{\"username\": \"" + user.getUsername() + "\"}"
            );
            logService.insert(log);
        }
        // Hủy session
        session.invalidate();
        return "redirect:/home";
    }
}
