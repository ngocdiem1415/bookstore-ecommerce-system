package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import vn.edu.hcmuaf.fit.bookstore.db.QUERIES;
import vn.edu.hcmuaf.fit.bookstore.entity.Role;

import java.util.List;

public interface RoleRepository extends JpaRepository<Role, Integer> {

    @Query(value = QUERIES.ROLE.SELECT_ROLE_ADMINS, nativeQuery = true)
    Integer getRoleByUid(Integer uid);

    @Query(value = QUERIES.ROLE.GET_PERMISSION_BY_USER_ID, nativeQuery = true)
    List<Integer> getPermissionByUserId(Integer uid);

    @Query(value = QUERIES.ROLE.GET_RESOURCE_PERMISSIONS_BY_USER_ID, nativeQuery = true)
    List<ResourcePermissionProjection> getResourcePermissionsByUserId(@Param("uid") Integer uid);
}
