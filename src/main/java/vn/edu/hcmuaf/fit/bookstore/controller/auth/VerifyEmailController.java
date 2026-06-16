package vn.edu.hcmuaf.fit.bookstore.controller.auth;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.entity.VerifyEmail;
import vn.edu.hcmuaf.fit.bookstore.service.EmailService;
import vn.edu.hcmuaf.fit.bookstore.service.LogService;
import vn.edu.hcmuaf.fit.bookstore.service.UserService;
import vn.edu.hcmuaf.fit.bookstore.service.VerifyEmailService;
import vn.edu.hcmuaf.fit.bookstore.util.RandomCode;

/**
 * Controller xác thực email.
 * Mỗi hành động (gửi code / xác thực code) được tách thành endpoint riêng
 * thay vì dùng ?action= để phân nhánh trong cùng 1 endpoint (không RESTful).
 */
@Slf4j
@Controller
@RequiredArgsConstructor
public class VerifyEmailController {

    private final LogService logService;
    private final UserService userService;
    private final VerifyEmailService verifyEmailService;
    private final EmailService emailService;

    @GetMapping("/verify")
    public String showVerifyPage(@RequestParam(required = false) String email, Model model) {
        model.addAttribute("email", email);
        return "user/email-verify";
    }

    @GetMapping("/success")
    public String showSuccessPage(Model model) {
        model.addAttribute("baoloi", "Chúc mừng! Bạn đã hoàn tất xác thực email.");
        return "user/verify-success";
    }

    @PostMapping("/verify/send-code")
    public String sendVerificationCode(@RequestParam("email") String email,
                                       HttpServletRequest request,
                                       HttpSession session,
                                       Model model) {
        Integer userId = (Integer) session.getAttribute("userId");
        String sessionId = session.getId();
        String ip = request.getRemoteAddr();

        if (userId == null) {
            return "redirect:/login";
        }

//        String verifyCode = RandomCode.randomCode();
        String verifyCode = "123456";
        verifyEmailService.saveVerifyEmail(email, verifyCode);
//        emailService.sendVerificationCode(email, verifyCode);

        logService.insert(new Log(userId, sessionId, ip, LogLevel.INFO, "email",
                "SEND_VERIFY_CODE", true, "Email: " + email, null));

        model.addAttribute("email", email);
        model.addAttribute("thongbao", "Mã xác nhận đã được gửi! Vui lòng kiểm tra email.");
        return "user/email-verify";
    }

    @PostMapping("/verify/validate")
    public String validateCode(@RequestParam("code") String code,
                               @RequestParam(value = "email", required = false) String email,
                               HttpServletRequest request,
                               HttpSession session,
                               Model model) {
        String sessionId = session.getId();
        String ip = request.getRemoteAddr();

        VerifyEmail verifyEmail = verifyEmailService.selectVerifyEmailByCode(code);
        if (verifyEmail != null && verifyEmail.isValid()) {
            String mail = verifyEmail.getEmail();
            userService.updateEmailVerifiedByEmail(mail);
            logService.insert(new Log(0, sessionId, ip, LogLevel.INFO, "email",
                    "EMAIL_VERIFIED", true, "Email: " + mail, null));
            return "redirect:/success";
        } else {
            model.addAttribute("baoloi", "Mã xác nhận không đúng hoặc đã hết hạn.");
            model.addAttribute("email", email);
            logService.insert(new Log(0, sessionId, ip, LogLevel.WARNING, "email",
                    "VERIFY_CODE_INVALID", false, "Input: " + code, null));
            return "user/email-verify";
        }
    }

}
