package vn.edu.hcmuaf.fit.bookstore.dto.request;

import lombok.Getter;
import lombok.Setter;
import org.springframework.web.multipart.MultipartFile;

@Getter
@Setter
public class UpdateProfileRequestDTO {
    private String username;
    private String email;
    private String phone;
    private String gender;
    private String birthdate;
    private MultipartFile imageFile;
}