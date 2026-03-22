package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.Embeddable;
import lombok.Data;

import java.io.Serializable;

@Embeddable
@Data
public class WishListDetailId implements Serializable {
    private Integer wid;
    private Integer bId;
}