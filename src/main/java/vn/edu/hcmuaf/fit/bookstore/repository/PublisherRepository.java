package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.Publisher;

import java.util.List;

@Repository
public interface PublisherRepository extends JpaRepository<Publisher, Integer> {
     List<Publisher> findAll();
}
