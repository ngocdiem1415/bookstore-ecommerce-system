package vn.edu.hcmuaf.fit.bookstore.controller.auth;

import com.google.gson.Gson;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import vn.edu.hcmuaf.fit.bookstore.dto.SignupRequest;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.exception.EmailAlreadyExistsException;
import vn.edu.hcmuaf.fit.bookstore.exception.UsernameAlreadyExistsException;
import vn.edu.hcmuaf.fit.bookstore.service.EmailService;
import vn.edu.hcmuaf.fit.bookstore.service.LogService;
import vn.edu.hcmuaf.fit.bookstore.service.LoginStracked.LoginAttemptTracker;
import vn.edu.hcmuaf.fit.bookstore.service.UserService;

import java.util.HashMap;
import java.util.Map;


@Controller
@RequiredArgsConstructor
public class SignupController {
    private final EmailService emailService;
    private final UserService userService;
    private final LogService logService;
    private final LoginAttemptTracker loginAttemptTracker;

    @GetMapping("/signup")
    public String showSignupPage() {
        return "user/Signup";
    }

    @PostMapping("/signup")
    public String handleSignup(@ModelAttribute SignupRequest signupRequest,
                               HttpServletRequest request,
                               Model model) {
        String ip = request.getRemoteAddr();
        try {
            // Truyền toàn bộ request xuống Service xử lý
            userService.register(signupRequest, ip, request.getSession().getId());
            model.addAttribute("baoloi", "Đăng ký thành công! Vui lòng kiểm tra email để xác nhận tài khoản");
            return "user/EmailVerify";
        } catch (UsernameAlreadyExistsException e) {
            // Chỉ chạy vào đây nếu lỗi là trùng Username
            logSignupFail(request.getSession().getId() ,ip, signupRequest.getEmail());
            model.addAttribute("baoloi", e.getMessage());
            model.addAttribute("errorField", "username");
            return "user/Signup";

        } catch (EmailAlreadyExistsException e) {
            // Chỉ chạy vào đây nếu lỗi là trùng Email
            logSignupFail(request.getSession().getId() ,ip, signupRequest.getEmail());
            model.addAttribute("baoloi", e.getMessage());
            model.addAttribute("errorField", "email");
            return "user/Signup";

        } catch (Exception e) {
            // Bắt các lỗi không xác định (lỗi kết nối DB, lỗi logic khác...)
            logSignupFail(request.getSession().getId() ,ip, signupRequest.getEmail());
            model.addAttribute("baoloi", "Lỗi hệ thống!");
            System.out.println(e.getMessage());
            return "user/Login";
        }
    }

    private void logSignupFail(String sessionId, String ip, String email) {
        if (loginAttemptTracker.shouldLogLoginFail(sessionId)) {
            Gson gson = new Gson();
            Map<String, String> data = new HashMap<>();
            data.put("email", email);

            Log log = new Log(null, sessionId, ip, LogLevel.WARNING, "signup", "SIGNUP_FAIL",
                    false, "{}", gson.toJson(data));
            logService.insert(log);
        }
        loginAttemptTracker.getAttempts(sessionId);
    }
}
