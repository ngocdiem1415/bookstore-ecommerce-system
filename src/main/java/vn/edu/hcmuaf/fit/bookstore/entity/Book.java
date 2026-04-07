package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;

@Entity
@Table(name = "books")
@Getter
@Setter
public class Book extends BaseEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "b_id")
    private Integer bId;
    private String title;
    private String author;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id")
    private Category category;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "p_id")
    private Publisher publisher;

    private Integer publishYear;
    private String dimensions;
    private BigDecimal weight;
    private Integer pageCount;
    private String format;
    private BigDecimal originalPrice;

    @Column(columnDefinition = "TEXT")
    private String description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "promotion_id")
    private Promotion promotion;

    private Integer soldQuantity = 0;
    private Integer stockQuantity;
    private Integer status = 0;

    @OneToMany(mappedBy = "book", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private List<Image> images;

    @OneToMany(mappedBy = "book", fetch = FetchType.LAZY)
    private List<Review> reviews;

    @Transient
    private Image thumbnail;

    @Transient
    private double rating;

    @Transient
    private BigDecimal salePrice;

    public BigDecimal getSalePrice() {
        if (this.salePrice == null) {
            if (this.originalPrice == null) return BigDecimal.ZERO;

            if (this.promotion != null && this.promotion.getDiscount() > 0) {
                BigDecimal discountPercent = BigDecimal.valueOf(this.promotion.getDiscount());
                this.salePrice = this.originalPrice.subtract(this.originalPrice.multiply(discountPercent))
                        .setScale(2, RoundingMode.HALF_UP);
            } else {
                this.salePrice = this.originalPrice;
            }
        }
        return this.salePrice;
    }
}