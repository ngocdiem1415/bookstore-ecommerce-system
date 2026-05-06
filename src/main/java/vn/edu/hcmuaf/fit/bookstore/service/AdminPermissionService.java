package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import vn.edu.hcmuaf.fit.bookstore.dto.response.admin.AdminPermissionResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.repository.ResourcePermissionProjection;
import vn.edu.hcmuaf.fit.bookstore.repository.RoleRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AdminPermissionService {
    private final RoleRepository roleRepository;

    public AdminPermissionResponseDTO getPermissions(Integer uid) {
        AdminPermissionResponseDTO dto = new AdminPermissionResponseDTO();
        if (uid == null) {
            return dto; // canAccessAdmin = false
        }

        List<ResourcePermissionProjection> perms = roleRepository.getResourcePermissionsByUserId(uid);

        if (perms != null && !perms.isEmpty()) {
            dto.setCanAccessAdmin(true); // Có record trong role_resource => được vào trang admin

            for (ResourcePermissionProjection p : perms) {
                String resCode = p.getResourceCode();
                Integer perm = p.getPermission();

                if (perm == null) continue;

                // Cơ chế bit (Linux): 4=Read, 2=Write, 1=Execute
                // Chú ý: Ở đây ta đang giả định rwx là 4+2+1=7.
                // Nếu quyền là 5 (4+1 - Read & Execute), thì:
                // >=4 là đúng (Read)
                // >=6 là sai (không có Write)
                // ==7 là sai (không Full)

                // Read (>=4)
                if (perm >= 4) {
                    dto.getReadableResources().add(resCode);
                }

                // Write (có chứa bit 2) -> dùng toán tử bitwise
                if ((perm & 2) == 2) {
                    dto.getWritableResources().add(resCode);
                }

                // Execute (có chứa bit 1) -> dùng toán tử bitwise
                if ((perm & 1) == 1) {
                    dto.getExecutableResources().add(resCode);
                }
            }
        }

        return dto;
    }
}
