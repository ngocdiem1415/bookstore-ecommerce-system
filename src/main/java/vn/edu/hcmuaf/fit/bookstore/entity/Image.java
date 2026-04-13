package vn.edu.hcmuaf.fit.bookstore.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "images")
@Getter
@Setter
public class Image {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer imgId;

    @ManyToOne
    @JoinColumn(name = "b_id")
    @JsonIgnore
    private Book book;
    private String sourceImg;
    private Integer isThumbnail;
}