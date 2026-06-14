package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "reviews")
@Getter
@Setter
public class Review {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer reviewId;

    @ManyToOne @JoinColumns({
            @JoinColumn(name = "invoice_id", referencedColumnName = "invoice_id", insertable = false, updatable = false),
            @JoinColumn(name = "b_id", referencedColumnName = "b_id", insertable = false, updatable = false)
    })
    private InvoiceDetail invoiceDetail;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "b_id")
    private Book book;

    @Column(name = "invoice_id")
    private Integer invoiceId;

    @ManyToOne @JoinColumn(name = "uid")
    private User user;

    private LocalDateTime reviewDate;
    private Integer rating;
    private String comment;
}
