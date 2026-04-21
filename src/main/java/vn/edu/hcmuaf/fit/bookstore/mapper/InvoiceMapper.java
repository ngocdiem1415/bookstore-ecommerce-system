package vn.edu.hcmuaf.fit.bookstore.mapper;


import org.springframework.stereotype.Component;
import vn.edu.hcmuaf.fit.bookstore.dto.response.InvoiceResponseDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.Invoice;

@Component
public class InvoiceMapper {

    public InvoiceResponseDTO toResponse(Invoice invoice, boolean hasReviews) {
        if (invoice == null) return null;

        InvoiceResponseDTO res = new InvoiceResponseDTO();
        res.setInvoiceId(invoice.getInvoiceId());
        res.setRecipientName(invoice.getRecipientName());
        if (invoice.getStatus() != null) {
            res.setStatus(invoice.getStatus().name());
        }
        res.setHasReviews(hasReviews);
        return res;
    }
}
