package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.dto.SignupRequest;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.exception.*;
import vn.edu.hcmuaf.fit.bookstore.repository.RoleRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.UserRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.VerifyEmailRepository;
import vn.edu.hcmuaf.fit.bookstore.util.RandomCode;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static org.springframework.data.jpa.domain.AbstractPersistable_.id;

@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;
    private final EmailService emailService;
    private final LogService logService;
    private final RoleRepository roleRepository;
    private final VerifyEmailService verifyEmailService;

    public User findByUsernameAndPassword(String username, String password) {
        String originPass = hashPassword(password);
        User user = userRepository.findByUsernameAndPassword(username, originPass);
        if (user == null) return null;
        return user;
    }

    // ma hoa mat khau
    public String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            md.update(password.getBytes());
            byte[] bytes = md.digest();

            StringBuilder sb = new StringBuilder();
            for (byte aByte : bytes) {
                sb.append(Integer.toString((aByte & 0xff) + 0x100, 16).substring(1));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return null;
        }
    }

    // Giai ma mat khau
    public String decodePassword(String password) {
        return password;
    }

    @Transactional
    public void register(SignupRequest req, String ip, String sessionId) {
        validateSignup(req);
        if (userRepository.existsByUsername(req.getUsername()))
            throw new UsernameAlreadyExistsException("Username đã tồn tại");
        if (userRepository.existsByEmail(req.getEmail())) throw new EmailAlreadyExistsException("Email đã tồn tại");

        String hashedPassword = hashPassword(req.getPassword());

        User user = new User();
        user.setUsername(req.getUsername());
        user.setPassword(hashedPassword);
        user.setEmail(req.getEmail());
        user.setGender(Gender.valueOf(req.getGender()));
        user.setPhone(req.getPhone());
        user.setDob(LocalDate.parse(req.getBirthdate()));
        user.setStatus(1);
        Role customerRole = roleRepository.findById(4)
                .orElseThrow(() -> new RuntimeException("Lỗi: Không tìm thấy vai trò CUSTOMER trong hệ thống!"));

        user.getRoles().add(customerRole);
        userRepository.save(user);

        Integer id = userRepository.findByUsername(req.getUsername()).getUid();
        Map<String, String> data = new HashMap<>();
        data.put("username", req.getUsername());
        data.put("email", req.getEmail());
        Log log = new Log(id, sessionId, ip, LogLevel.INFO, "signup", "SIGNUP_SUCCESS",
                false, "{}", data.toString());
        logService.insert(log);

        String verifyCode = RandomCode.randomCode();
        emailService.sendVerificationCode(user.getEmail(), verifyCode);
        verifyEmailService.saveVerifyEmail(req.getEmail(), verifyCode);
    }

    private void validateSignup(SignupRequest req) {
        if (!req.getEmail().matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
            throw new InvalidEmailException("Email không đúng định dạng (Ví dụ: abc@gmail.com)");
        }
        if (!req.getPhone().matches("0\\d{9}")) {
            throw new InvalidPhoneException("Số điện thoại phải bắt đầu bằng số 0 và có 10 chữ số");
        }
        if (req.getGender() == null || (!req.getGender().equals("male") &&
                !req.getGender().equals("female") && !req.getGender().equals("other"))) {
            throw new InvalidGenderException("Giới tính phải là male, female hoặc other");
        }
    }

    @Transactional
    public void updateEmailVerifiedByEmail(String email) {
        userRepository.updateEmailVerifiedByEmail(email);
    }

}
