package vn.edu.hcmuaf.fit.bookstore.dto.response.admin;

import lombok.Getter;
import lombok.Setter;

import java.time.LocalDate;

/**
 * AdminUserResponseDTO — dữ liệu user trả về cho admin table.
 * QUAN TRỌNG: Không bao giờ expose password, verificationCode, bcrypt hash.
 */
@Getter
@Setter
public class AdminUserResponseDTO {
    private Integer uid;
    private String username;
    private String email;
    private String phone;
    private String gender;
    private LocalDate dob;
    private String avatar;
    private Integer status; // 1=active, 0=locked
    private String roleName; // "ADMIN" | "USER"
}
