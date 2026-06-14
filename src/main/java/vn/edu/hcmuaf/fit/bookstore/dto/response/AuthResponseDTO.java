package vn.edu.hcmuaf.fit.bookstore.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AuthResponseDTO {
    private boolean success;
    private String message;
    private String redirectUrl;
    private String errorField;
}
