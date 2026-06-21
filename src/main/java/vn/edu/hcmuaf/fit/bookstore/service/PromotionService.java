package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Promotion;
import vn.edu.hcmuaf.fit.bookstore.repository.PromotionRepository;

import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class PromotionService {

    private final PromotionRepository promotionRepository;

    public List<Promotion> findAll() {
        return promotionRepository.findAll();
    }

    public Promotion findById(Integer id) {
        return promotionRepository.findById(id).orElse(null);
    }

    @Transactional
    public Promotion create(String name, double discountPercent,
                            LocalDateTime startDate, LocalDateTime endDate) {
        validate(name, discountPercent, startDate, endDate);
        Promotion promo = new Promotion();
        promo.setPromotionName(name.trim());
        promo.setDiscount(discountPercent / 100.0); // lưu dạng 0.30
        promo.setStartDate(startDate);
        promo.setEndDate(endDate);
        promo.setIsActive(calculateActive(startDate, endDate));
        log.info("Created promotion: {} ({}%)", name, discountPercent);
        return promotionRepository.save(promo);
    }

    @Transactional
    public Promotion update(Integer id, String name, double discountPercent,
                            LocalDateTime startDate, LocalDateTime endDate) {
        validate(name, discountPercent, startDate, endDate);
        Promotion promo = promotionRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Promotion not found: " + id));
        promo.setPromotionName(name.trim());
        promo.setDiscount(discountPercent / 100.0);
        promo.setStartDate(startDate);
        promo.setEndDate(endDate);
        promo.setIsActive(calculateActive(startDate, endDate));
        log.info("Updated promotion ID={}", id);
        return promotionRepository.save(promo);
    }

    @Transactional
    public void delete(Integer id) {
        if (!promotionRepository.existsById(id))
            throw new RuntimeException("Promotion not found: " + id);
        promotionRepository.deleteById(id);
        log.info("Deleted promotion ID={}", id);
    }

    private void validate(String name, double discountPercent,
                          LocalDateTime startDate, LocalDateTime endDate) {
        if (name == null || name.trim().isEmpty()) {
            throw new IllegalArgumentException("Promotion name is required");
        }
        if (discountPercent < 0 || discountPercent > 100) {
            throw new IllegalArgumentException("Discount must be between 0 and 100");
        }
        if (startDate != null && endDate != null && startDate.isAfter(endDate)) {
            throw new IllegalArgumentException("Start date must not be after end date");
        }
    }

    private int calculateActive(LocalDateTime startDate, LocalDateTime endDate) {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime effectiveEndDate = endDate != null && LocalTime.MIDNIGHT.equals(endDate.toLocalTime())
                ? endDate.plusDays(1).minusNanos(1)
                : endDate;
        return startDate != null
                && effectiveEndDate != null
                && !startDate.isAfter(now)
                && !effectiveEndDate.isBefore(now) ? 1 : 0;
    }
}
