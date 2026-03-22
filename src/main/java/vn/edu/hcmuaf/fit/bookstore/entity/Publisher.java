package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "publishers")
@Getter
@Setter
public class Publisher {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer pId;

    @Column(name = "p_name", nullable = false, length = 50)
    private String pName;

    @Column(name = "p_address", columnDefinition = "TEXT")
    private String pAddress;

    @Column(name = "p_phone", length = 15)
    private String pPhone;
}