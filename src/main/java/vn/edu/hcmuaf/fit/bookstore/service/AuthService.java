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

    @Transactional
    public User authenticate(String username, String password, String sessionId, String ip) {
        User user = userService.findByUsername(username);

        if (user == null) {
            handleLoginFail(sessionId, ip, username, LogLevel.WARNING, "LOGIN_FAIL");
            throw new RuntimeException("Tên đăng nhập hoặc mật khẩu không đúng");
        }

        if (user.getStatus() == 0) {
            handleLoginFail(sessionId, ip, username, LogLevel.ALERT, "LOGIN_INACTIVE");
            throw new RuntimeException("Tài khoản chưa được kích hoạt");
        }

        if (user.getStatus() == 2) {
            handleLoginFail(sessionId, ip, username, LogLevel.ALERT, "BLOCK");
            throw new RuntimeException("Tài khoản đã bị khóa");
        }

        if (!userService.correctPwd(username, password)) {
            handleLoginFail(sessionId, ip, username, LogLevel.WARNING, "LOGIN_FAIL");
            throw new RuntimeException("Tên đăng nhập hoặc mật khẩu không đúng");
        }

        saveLog(user.getUid(), sessionId, ip, LogLevel.INFO, "LOGIN_SUCCESS", username);
        attemptService.reset(sessionId);
        return user;
    }

    private void handleLoginFail(String sessionId, String ip, String username, LogLevel level, String action) {
        if (attemptService.shouldLogLoginFail(sessionId)) {
            saveLog(null, sessionId, ip, level, action, username);
        }
        attemptService.getAttempts(sessionId);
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
