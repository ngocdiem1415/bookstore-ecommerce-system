package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import vn.edu.hcmuaf.fit.bookstore.dto.request.SignupRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.dto.request.UpdateProfileRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.*;
import vn.edu.hcmuaf.fit.bookstore.exception.*;
import vn.edu.hcmuaf.fit.bookstore.integration.cloudinary.ImageUploadService;
import vn.edu.hcmuaf.fit.bookstore.repository.RoleRepository;
import vn.edu.hcmuaf.fit.bookstore.repository.UserRepository;
import vn.edu.hcmuaf.fit.bookstore.util.RandomCode;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;
    private final EmailService emailService;
    private final LogService logService;
    private final RoleRepository roleRepository;
    private final VerifyEmailService verifyEmailService;
    private final PasswordEncoder passwordEncoder;
    private final ImageUploadService cloudinary;

    public User findByUsernameAndPassword(String username, String rawPassword) {
        User user = userRepository.findByUsername(username);
        if (user == null) {
            throw new RuntimeException("Tên đăng nhập không tồn tại!");
        }
        // 2. BCrypt tự so sánh raw password với hash đã lưu trong DB
        if (!passwordEncoder.matches(rawPassword, user.getPassword())) {
            throw new RuntimeException("Sai tên đăng nhập hoặc mật khẩu");
        }
        return user;
    }


    public String hashPassword(String rawPassword) {
        return passwordEncoder.encode(rawPassword);
    }


    @Transactional
    public void register(SignupRequestDTO req, String ip, String sessionId) {
        validateSignup(req);
        if (userRepository.existsByUsername(req.getUsername()))
            throw new UsernameAlreadyExistsException("Username đã tồn tại");
        if (userRepository.existsByEmail(req.getEmail()))
            throw new EmailAlreadyExistsException("Email đã tồn tại");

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
        User savedUser = userRepository.save(user);

        Integer id = savedUser.getUid();
        Map<String, String> data = new HashMap<>();
        data.put("username", req.getUsername());
        data.put("email", req.getEmail());
        Log log = new Log(id, sessionId, ip, LogLevel.INFO, "signup", "SIGNUP_SUCCESS",
                false, "{}", data.toString());
        logService.insert(log);

//        String verifyCode = RandomCode.randomCode();
        String verifyCode = "123456";
//        emailService.sendVerificationCode(user.getEmail(), verifyCode);
        verifyEmailService.saveVerifyEmail(req.getEmail(), verifyCode);
    }

    private void validateSignup(SignupRequestDTO req) {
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

    @Transactional
    public User updateProfile(Integer userId, UpdateProfileRequestDTO req, MultipartFile imageFile, String ip, String sessionId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        com.google.gson.Gson gson = new com.google.gson.Gson();
        Map<String, String> dataBefore = new HashMap<>();
        dataBefore.put("username", user.getUsername());
        dataBefore.put("email", user.getEmail());
        dataBefore.put("phone", user.getPhone());
        dataBefore.put("gender", user.getGender() != null ? user.getGender().name().toLowerCase() : "");
        dataBefore.put("dob", user.getDob() != null ? user.getDob().toString() : "");
        dataBefore.put("avatar", user.getAvatar());

        if (req.getUsername() == null || req.getEmail() == null || req.getUsername().isBlank() || req.getEmail().isBlank()) {
            throw new RuntimeException("Tên đăng nhập và Email không được để trống");
        }
        if (!req.getEmail().matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
            throw new RuntimeException("Email không hợp lệ");
        }
        if (req.getPhone() != null && !req.getPhone().matches("0\\d{9}")) {
            throw new RuntimeException("Số điện thoại không hợp lệ (10 số, bắt đầu bằng 0)");
        }

        // Handle Image Upload
        String imageUrl = user.getAvatar();
        if (imageFile != null && !imageFile.isEmpty()) {
            try {
                imageUrl = cloudinary.uploadImage(imageFile);
            } catch (Exception e) {
                logService.insert(new Log(userId, sessionId, ip, LogLevel.WARNING, "profile", "UPLOAD_IMAGE_FAIL",
                        false, gson.toJson(dataBefore), "{}"));
                throw new RuntimeException("Lỗi khi tải ảnh lên");
            }
        }

        try {
            // Update Entity
            user.setUsername(req.getUsername());
            user.setEmail(req.getEmail());
            user.setPhone(req.getPhone());
            if (req.getGender() != null) {
                user.setGender(Gender.valueOf(req.getGender().toLowerCase()));
            }
            if (req.getBirthdate() != null && !req.getBirthdate().isBlank()) {
                user.setDob(LocalDate.parse(req.getBirthdate()));
            }
            user.setAvatar(imageUrl);
            userRepository.save(user);

            // Log success
            Map<String, String> dataAfter = new HashMap<>();
            dataAfter.put("username", req.getUsername());
            dataAfter.put("email", req.getEmail());
            dataAfter.put("phone", req.getPhone());
            dataAfter.put("gender", req.getGender());
            dataAfter.put("dob", req.getBirthdate());
            dataAfter.put("avatar", imageUrl);

            logService.insert(new Log(userId, sessionId, ip, LogLevel.INFO, "profile", "UPDATE_PROFILE_SUCCESS",
                    false, gson.toJson(dataBefore), gson.toJson(dataAfter)));

            return user;

        } catch (Exception e) {
            logService.insert(new Log(userId, sessionId, ip, LogLevel.WARNING, "profile", "UPDATE_PROFILE_FAIL",
                    false, gson.toJson(dataBefore), "{}"));
            throw (e instanceof RuntimeException) ? (RuntimeException) e : new RuntimeException("Lỗi khi cập nhật thông tin: " + e.getMessage());
        }
    }

    @Transactional(readOnly = true)
    public java.util.List<User> findAll() {
        return userRepository.findAll();
    }

    @Transactional(readOnly = true)
    public User findById(Integer id) {
        return userRepository.findById(id).orElse(null);
    }

    @Transactional
    public void deleteById(Integer id) {
        userRepository.deleteById(id);
    }

    @Transactional
    public void updateStatus(Integer id, Integer status) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found: " + id));
        user.setStatus(status);
        userRepository.save(user);
    }

    @Transactional(readOnly = true)
    public java.util.List<User> findAllAdmins() {
        // User.roles là Set<Role> (ManyToMany), lọc user có role tên "ADMIN"
        return userRepository.findAll().stream()
                .filter(u -> u.getRoles() != null &&
                        u.getRoles().stream().anyMatch(r -> "ADMIN".equalsIgnoreCase(r.getRoleName())))
                .collect(java.util.stream.Collectors.toList());
    }

    public int getTotalUserInDay() {
        return userRepository.totalUserByDay();
    }

    public User save(User user) {
        return userRepository.save(user);
    }

    public User findByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    public boolean correctPwd(String username, String password) {
        User user = userRepository.findByUsername(username);
        if (user == null) {
            return false;
        }
        return passwordEncoder.matches(password, user.getPassword());
    }

}
