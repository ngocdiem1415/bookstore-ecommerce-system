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

    /**
     * Lấy resource_code + permission của user dựa trên:
     *   user_roles (uid→role_id) → role_resource (role_id→resource_id+permission) → resource (resource_code)
     *
     * Kết quả:
     *   ADMIN       → [USER_MGMT:7, PRODUCT_MGMT:7, ORDER_MGMT:7, ...]  (8 rows)
     *   ORDER_STAFF → [ORDER_MGMT:7, USER_MGMT:4, PRODUCT_MGMT:4]        (3 rows)
     *   CUSTOMER    → []  (rỗng — không có row trong role_resource)
     *
     */
    @Query(value = QUERIES.ROLE.GET_RESOURCE_PERMISSIONS_BY_USER_ID, nativeQuery = true)
    List<ResourcePermissionProjection> getResourcePermissionsByUserId(@Param("uid") Integer uid);
}
