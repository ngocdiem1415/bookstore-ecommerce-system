package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import vn.edu.hcmuaf.fit.bookstore.repository.RoleRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
public class RoleService {
    private final RoleRepository roleRepository;

    public Integer getRoles(Integer uid) {
        return roleRepository.getRoleByUid(uid);
    }

    public List<Integer>  getPermissionByUserId(Integer uid) {
        return roleRepository.getPermissionByUserId(uid);
    }

}

