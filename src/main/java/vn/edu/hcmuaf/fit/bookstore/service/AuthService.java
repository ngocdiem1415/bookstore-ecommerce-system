package vn.edu.hcmuaf.fit.bookstore.service;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.repository.LogRepository;
import vn.edu.hcmuaf.fit.bookstore.service.LoginStracked.LoginAttemptTracker;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AuthService {
    private final UserService userService;
    private final LogRepository logRepository;
    private final RoleService roleService;
    private final LoginAttemptTracker attemptService;

    @Transactional
    public String authenticate(String username, String password, HttpSession session, String ip) {
        String sessionId = session.getId();
        User user = userService.findByUsernameAndPassword(username, password);

        if (user == null) {
            if (attemptService.shouldLogLoginFail(sessionId)) {
                saveLog(null, sessionId, ip, LogLevel.WARNING, "LOGIN_FAIL", username);
            }
            attemptService.getAttempts(sessionId); // Tăng số lần thử
            return "Sai tên đăng nhập hoặc mật khẩu";
        }

        if (user.getStatus() == 0) {
            if (attemptService.shouldLogLoginFail(sessionId)) {
                saveLog(null, sessionId, ip, LogLevel.ALERT, "LOGIN_INACTIVE", username);
            }
            attemptService.getAttempts(sessionId);
            return "Tài khoản chưa được kích hoạt";
        }

        session.setAttribute("userSession", user);

        // Lấy danh sách mã quyền (Permissions)
        List<Integer> permissions = roleService.getPermissionByUserId(user.getUid());
        session.setAttribute("permissions", permissions);

        saveLog(user.getUid(), sessionId, ip, LogLevel.INFO, "LOGIN_SUCCESS", username);
        attemptService.reset(sessionId);

        return "SUCCESS";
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
