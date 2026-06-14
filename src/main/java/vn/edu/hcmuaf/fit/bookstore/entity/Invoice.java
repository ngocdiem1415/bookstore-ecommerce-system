package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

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
    private LocalDateTime completionDate;

    @OneToMany(mappedBy = "invoice", fetch = FetchType.LAZY)
    private List<InvoiceDetail> invoiceDetails;

    @OneToOne(mappedBy = "invoice", fetch = FetchType.LAZY)
    private Payment payment;

//    @Transient
//    public BigDecimal getTotalAmount() {
//        if (invoiceDetails == null) return BigDecimal.ZERO;
//        return invoiceDetails.stream()
//                .map(d -> d.getUnitPrice().multiply(BigDecimal.valueOf(d.getQuantity())))
//                .reduce(BigDecimal.ZERO, BigDecimal::add)
//                .add(shippingFee != null ? shippingFee : BigDecimal.ZERO);
//    }

}
