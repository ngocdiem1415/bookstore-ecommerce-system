package vn.edu.hcmuaf.fit.bookstore.entity.stock;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.CreationTimestamp;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;

import java.time.LocalDateTime;

@Entity
@Table(name = "stocks")
@Getter
@Setter
public class Stock {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer stockId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "b_id", nullable = false)
    private Book book;

    @Column(nullable = false)
    private Integer quantity;

    @CreationTimestamp
    private LocalDateTime stockDate;
}
