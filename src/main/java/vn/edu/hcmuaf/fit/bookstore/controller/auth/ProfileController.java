package vn.edu.hcmuaf.fit.bookstore.controller.auth;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.edu.hcmuaf.fit.bookstore.dto.request.UpdateProfileRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.User;
import vn.edu.hcmuaf.fit.bookstore.service.RoleService;
import vn.edu.hcmuaf.fit.bookstore.service.UserService;

import java.util.List;

@Controller
@RequestMapping("/profile")
@RequiredArgsConstructor
public class ProfileController {
    private final UserService userService;
    private final RoleService roleService;

    @GetMapping
    public String profile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("userSession");
        if (user == null) return "redirect:/login";

        List<Integer> permissions = roleService.getPermissionByUserId(user.getUid());
        boolean isAdmin = permissions != null && permissions.contains(1);

        model.addAttribute("isAdmin", isAdmin);
        model.addAttribute("user", user);
        return "user/profile";
    }

    @PostMapping
    public String updateProfile(
            @ModelAttribute UpdateProfileRequestDTO req,
            @RequestParam(value = "imageFile", required = false) MultipartFile imageFile,
            HttpSession session,
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {

        User user = (User) session.getAttribute("userSession");
        if (user == null) return "redirect:/login";

        try {
            String ip = request.getRemoteAddr();
            String sessionId = session.getId();
            User updatedUser = userService.updateProfile(user.getUid(), req, imageFile, ip, sessionId);
            session.setAttribute("userSession", updatedUser);
            redirectAttributes.addFlashAttribute("successMessage", "Cập nhật hồ sơ thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("baoloi", e.getMessage());
        }

        return "redirect:/profile";
    }
}