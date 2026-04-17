package vn.edu.hcmuaf.fit.bookstore.dto.request;

import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
public class PrepareCheckoutRequestDTO {
    private List<Integer> selectedVariants;
}