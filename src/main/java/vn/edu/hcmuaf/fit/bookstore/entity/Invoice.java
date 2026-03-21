package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "invoices")
@Getter
@Setter
public class Invoice {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer invoiceId;
    @ManyToOne
    @JoinColumn(name = "uid")
    private User user;
    private String recipientName;
    private String recipientPhone;
    private String address;
    private LocalDateTime orderDate;

    @Enumerated(EnumType.STRING)
    private OrderStatus status;
    private BigDecimal shippingFee;
}
