package vn.edu.hcmuaf.fit.bookstore.entity;


import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "wishlist_details")
@Getter
@Setter
public class WishListDetail {
    @EmbeddedId
    private WishListDetailId id;

    @ManyToOne
    @MapsId("wid") @JoinColumn(name = "wid")
    private WishList wishList;

    @ManyToOne @MapsId("bId") @JoinColumn(name = "b_id")
    private Book book;

    private LocalDateTime addedDate;
}
