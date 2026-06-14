package vn.edu.hcmuaf.fit.bookstore.dto.request.admin;

import lombok.Getter;
import lombok.Setter;

import java.time.LocalDate;

@Getter
@Setter
public class AdminAdminRequestDTO {
    private String username;
    private String email;
    private String phone;
    private String gender;
    private LocalDate dob;
    private String password;
    private Long[] roleIds;
    private Integer status;
}
