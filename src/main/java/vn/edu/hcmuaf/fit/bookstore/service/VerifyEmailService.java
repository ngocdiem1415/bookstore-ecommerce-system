package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.VerifyEmail;
import vn.edu.hcmuaf.fit.bookstore.repository.VerifyEmailRepository;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class VerifyEmailService {
    private final VerifyEmailRepository verifyEmailRepository;

    // Luu mã token vào database và gửi email xác minh
    @Transactional
    public void saveVerifyEmail(String email, String token) {
        LocalDateTime createdAt = LocalDateTime.now();
        LocalDateTime expiresAt = createdAt.plusMinutes(2);

        Timestamp createdTimestamp = Timestamp.valueOf(createdAt);
        Timestamp expiresTimestamp = Timestamp.valueOf(expiresAt);
        verifyEmailRepository.insertVerifyEmail(email, token, expiresTimestamp);
    }

    @Transactional(readOnly = true)
    public VerifyEmail selectVerifyEmailByCode(String code) {
        List<VerifyEmail> verifyEmails = verifyEmailRepository.findByToken(code);
        if (verifyEmails.isEmpty()) {
            return null;
        }
        return verifyEmails.get(0);
    }
}
