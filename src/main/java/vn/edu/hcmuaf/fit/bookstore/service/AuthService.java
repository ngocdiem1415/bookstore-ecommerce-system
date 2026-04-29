package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.repository.LogRepository;
import vn.edu.hcmuaf.fit.bookstore.service.LoginTracked.LoginAttemptTracker;

@Service
@RequiredArgsConstructor
public class AuthService {
    private final UserService userService;
    private final LogRepository logRepository;
    private final LoginAttemptTracker attemptService;

    /**
     * Xác thực người dùng và trả về User nếu thành công.
     * Ném RuntimeException với message lỗi cụ thể nếu thất bại.
     */
    @Transactional
    public User authenticate(String username, String password, String sessionId, String ip) {
        User user = userService.findByUsernameAndPassword(username, password);

        if (user == null) {
            if (attemptService.shouldLogLoginFail(sessionId)) {
                saveLog(null, sessionId, ip, LogLevel.WARNING, "LOGIN_FAIL", username);
            }
            attemptService.getAttempts(sessionId); // Tăng số lần thử
            throw new RuntimeException("Sai tên đăng nhập hoặc mật khẩu");
        }
        if (user.getStatus() == 0) {
            if (attemptService.shouldLogLoginFail(sessionId)) {
                saveLog(null, sessionId, ip, LogLevel.ALERT, "LOGIN_INACTIVE", username);
            }
            attemptService.getAttempts(sessionId);
            throw new RuntimeException("Tài khoản chưa được kích hoạt");
        }
        saveLog(user.getUid(), sessionId, ip, LogLevel.INFO, "LOGIN_SUCCESS", username);
        attemptService.reset(sessionId);

        return user;
    }
    private void saveLog(Integer uid, String sid, String ip, LogLevel level, String action, String username) {
        Log log = new Log();
        log.setUserId(uid);
        log.setSessionId(sid);
        log.setIpAddress(ip);
        log.setLevel(level);
        log.setResource("login");
        log.setAction(action);
        log.setLocked(false);
        log.setDataBefore("{}");
        log.setDataAfter("{\"username\": \"" + username + "\"}");
        logRepository.save(log);
    }
}
