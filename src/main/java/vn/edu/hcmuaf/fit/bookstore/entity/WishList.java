package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Entity
@Table(name = "wish_lists")
@Getter
@Setter
public class WishList extends BaseEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer wid;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "uid", unique = true)
    private User user;

    @OneToMany(mappedBy = "wishList", cascade = CascadeType.ALL)
    private List<WishListDetail> details;
}
