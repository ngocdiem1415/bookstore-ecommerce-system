package vn.edu.hcmuaf.fit.bookstore.dto;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class SignupRequest {
    private String username;
    private String password;
    private String email;
    private String gender;
    private String phone;
    private String birthdate;
}