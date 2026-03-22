package vn.edu.hcmuaf.fit.bookstore.service.LoginStracked;

import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class LoginAttemptTracker {
    private final Map<String, Integer> failedLoginAttempts = new java.util.concurrent.ConcurrentHashMap<>();

    public boolean shouldLogLoginFail(String sessionId) {
        int attempts = failedLoginAttempts.getOrDefault(sessionId, 0) + 1;
        failedLoginAttempts.put(sessionId, attempts);
        // Log lần đầu hoặc mỗi 5 lần thất bại
        return attempts == 1 || attempts % 5 == 0;
    }

    public void reset(String sessionId) {
        failedLoginAttempts.remove(sessionId);
    }

    public int getAttempts(String sessionId) {
        return failedLoginAttempts.getOrDefault(sessionId, 0);
    }

}

