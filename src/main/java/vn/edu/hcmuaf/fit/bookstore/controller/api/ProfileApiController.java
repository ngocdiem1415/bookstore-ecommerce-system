package vn.edu.hcmuaf.fit.bookstore.controller.api;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.edu.hcmuaf.fit.bookstore.dto.request.UpdateProfileRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.service.UserService;

@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class ProfileApiController {
    private final UserService userService;

    @PutMapping("/{id}")
    public ResponseEntity<?> updateProfile(
            @PathVariable int id,
            @ModelAttribute UpdateProfileRequestDTO requestDto,
            jakarta.servlet.http.HttpServletRequest request
    ) {
        String ip = request.getRemoteAddr();
        String sessionId = request.getSession().getId();
        userService.updateProfile(id, requestDto, requestDto.getImageFile(), ip, sessionId);
        return ResponseEntity.ok("Update success");
    }
}
