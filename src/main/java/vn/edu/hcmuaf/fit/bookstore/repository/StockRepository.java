package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.entity.stock.Stock;

@Repository
public interface StockRepository extends JpaRepository<Stock, Integer> {


}
