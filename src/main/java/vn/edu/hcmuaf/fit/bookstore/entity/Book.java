package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.util.List;

@Entity
@Table(name = "books")
@Getter
@Setter
public class Book extends BaseEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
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

    @OneToMany(mappedBy = "book", cascade = CascadeType.ALL)
    private List<Image> images;

    @Transient
    private Image thumbnail;

    @Transient
    private double rating;

    @Transient
    private double salePrice;

    public double getSalePrice(){
        if (originalPrice == null) return 0.0;
        double basePrice = originalPrice.doubleValue();
        if (promotion == null) return basePrice;
        double discountVal = promotion.getDiscount().doubleValue();
        return basePrice - (basePrice * (discountVal / 100.0));
    }
}