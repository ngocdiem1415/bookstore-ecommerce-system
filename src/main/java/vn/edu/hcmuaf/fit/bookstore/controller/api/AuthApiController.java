package vn.edu.hcmuaf.fit.bookstore.controller.api;

import com.google.gson.Gson;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vn.edu.hcmuaf.fit.bookstore.dto.request.LoginRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.request.SignupRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.response.AuthResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.exception.EmailAlreadyExistsException;
import vn.edu.hcmuaf.fit.bookstore.exception.UsernameAlreadyExistsException;
import vn.edu.hcmuaf.fit.bookstore.service.AuthService;
import vn.edu.hcmuaf.fit.bookstore.service.LogService;
import vn.edu.hcmuaf.fit.bookstore.service.LoginTracked.LoginAttemptTracker;
import vn.edu.hcmuaf.fit.bookstore.service.RoleService;
import vn.edu.hcmuaf.fit.bookstore.service.UserService;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthApiController {

    private final AuthService authService;
    private final UserService userService;
    private final RoleService roleService;
    private final LogService logService;
    private final LoginAttemptTracker loginAttemptTracker;

    @PostMapping("/login")
    public ResponseEntity<AuthResponseDTO> login(@RequestBody LoginRequestDTO loginRequest,
                                                 HttpServletRequest request,
                                                 HttpSession session) {
        String ip = request.getRemoteAddr();
        String sessionId = session.getId();
        try {
            User user = authService.authenticate(loginRequest.getUsername(), loginRequest.getPassword(), sessionId, ip);

            session.setAttribute("userSession", user);
            List<Integer> permissions = roleService.getPermissionByUserId(user.getUid());
            session.setAttribute("permissions", permissions);

            String redirectUrl = "/home";
            if (permissions != null && !permissions.isEmpty()) {
                redirectUrl = "/admin/dashboard";
            }

            AuthResponseDTO response = AuthResponseDTO.builder()
                    .success(true)
                    .message("Đăng nhập thành công!")
                    .redirectUrl(redirectUrl)
                    .build();

            return ResponseEntity.ok(response);
        } catch (RuntimeException e) {
            AuthResponseDTO response = AuthResponseDTO.builder()
                    .success(false)
                    .message(e.getMessage())
                    .build();
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(response);
        }
    }

    @PostMapping("/signup")
    public ResponseEntity<AuthResponseDTO> signup(@RequestBody SignupRequestDTO signupRequest,
                                                  HttpServletRequest request,
                                                  HttpSession session) {
        String ip = request.getRemoteAddr();
        String sessionId = session.getId();
        try {
            userService.register(signupRequest, ip, sessionId);

            AuthResponseDTO response = AuthResponseDTO.builder()
                    .success(true)
                    .message("Đăng ký thành công! Vui lòng kiểm tra email để xác nhận tài khoản")
                    .redirectUrl("/verify")
                    .build();

            return ResponseEntity.ok(response);
        } catch (UsernameAlreadyExistsException e) {
            logSignupFail(sessionId, ip, signupRequest.getEmail());
            AuthResponseDTO response = AuthResponseDTO.builder()
                    .success(false)
                    .message(e.getMessage())
                    .errorField("username")
                    .build();
            return ResponseEntity.badRequest().body(response);
        } catch (EmailAlreadyExistsException e) {
            logSignupFail(sessionId, ip, signupRequest.getEmail());
            AuthResponseDTO response = AuthResponseDTO.builder()
                    .success(false)
                    .message(e.getMessage())
                    .errorField("email")
                    .build();
            return ResponseEntity.badRequest().body(response);
        } catch (Exception e) {
            logSignupFail(sessionId, ip, signupRequest.getEmail());
            log.error("Lỗi không xác định khi đăng ký user {}: {}", signupRequest.getEmail(), e.getMessage(), e);
            AuthResponseDTO response = AuthResponseDTO.builder()
                    .success(false)
                    .message("Lỗi hệ thống!")
                    .build();
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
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
