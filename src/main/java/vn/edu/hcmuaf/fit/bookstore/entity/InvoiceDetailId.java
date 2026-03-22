package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

import java.io.Serializable;

@Embeddable
public class InvoiceDetailId implements Serializable {

    @Column(name = "invoice_id")
    private Integer invoiceId;

    @Column(name = "b_id")
    private Integer bId;

    // equals() & hashCode() BẮT BUỘC
}
