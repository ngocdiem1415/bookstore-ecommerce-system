package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "promotions")
@Getter
@Setter
public class Promotion {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "promotion_id")
    private Integer promotionId;

    @Column(unique = true, nullable = false)
    private String promotionName;

    private double discount;

    private LocalDateTime startDate;
    private LocalDateTime endDate;

    @Column(name = "is_active")
    private Integer isActive = 0;

    @OneToMany(mappedBy = "promotion")
    private List<Book> books;

    public boolean isActive() {
        return isActive != null && isActive == 1;
    }
}
