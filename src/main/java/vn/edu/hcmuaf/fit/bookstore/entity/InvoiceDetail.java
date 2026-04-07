package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Entity
@Table(name = "invoice_details")
@Getter
@Setter
public class InvoiceDetail {
    @EmbeddedId
    private InvoiceDetailId id;

    @ManyToOne
    @MapsId("invoiceId")
    @JoinColumn(name = "invoice_id")
    private Invoice invoice;

    @ManyToOne @MapsId("bId")
    @JoinColumn(name = "b_id")
    private Book book;

    private Integer quantity;
    private BigDecimal unitPrice;
}