package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "password_reset_tokens")
@Getter
@Setter
public class VerifyEmail extends BaseEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    private String email;
    private String token;           // Token dùng để reset password

    @Column(name = "expires_at")
    private LocalDateTime expiresAt;

    public boolean isValid() {
        return expiresAt != null; // Kiểm tra mã có hết hạn hay không
    }
}
