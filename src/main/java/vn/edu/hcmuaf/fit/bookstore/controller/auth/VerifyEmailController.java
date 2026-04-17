package vn.edu.hcmuaf.fit.bookstore.controller.auth;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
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
        return "user/emailVerify";
    }

    @GetMapping("/success")
    public String showSuccessPage(Model model) {
        model.addAttribute("baoloi", "Chúc mừng! Bạn đã hoàn tất xác thực email.");

        return "user/successVerify";
    }

    @PostMapping("/verify")
    public String handleVerify(@RequestParam("action") String action,
                               @RequestParam(value = "email", required = false) String email,
                               @RequestParam(value = "code", required = false) String code,
                               HttpServletRequest request,
                               HttpSession session,
                               Model model) {

        Integer userId = (Integer) session.getAttribute("userId");
        String sessionId = session.getId();
        String ip = request.getRemoteAddr();

        if ("sendcode".equals(action)) {
            if (userId != null) {
                String verifyCode = RandomCode.randomCode();

                verifyEmailService.saveVerifyEmail(email, verifyCode);
                emailService.sendVerificationCode(email, verifyCode);

                logService.insert(new Log(userId, sessionId, ip, LogLevel.INFO, "email", "SEND_VERIFY_CODE", true, "Email: " + email, null));

                model.addAttribute("email", email);
                model.addAttribute("thongbao", "Mã xác nhận đã được gửi! Vui lòng kiểm tra email.");
                return "user/emailVerify";
            } else {
                return "redirect:/login";
            }
        } else if ("validateCode".equals(action)) {
            VerifyEmail verifyEmail = verifyEmailService.selectVerifyEmailByCode(code);
            if (verifyEmail != null && verifyEmail.isValid()) {
                String mail = verifyEmail.getEmail();
                userService.updateEmailVerifiedByEmail(mail);

                logService.insert(new Log(0, sessionId, ip, LogLevel.INFO, "email", "EMAIL_VERIFIED", true, "Email: " + mail, null));
                return "redirect:/success";
            } else {
                model.addAttribute("baoloi", "Mã xác nhận không đúng hoặc đã hết hạn.");
                logService.insert(new Log(0, sessionId, ip, LogLevel.WARNING, "email", "VERIFY_CODE_INVALID", false, "Input: " + code, null));
                return "user/emailVerify";
            }        }
        return "redirect:/error";
    }

}