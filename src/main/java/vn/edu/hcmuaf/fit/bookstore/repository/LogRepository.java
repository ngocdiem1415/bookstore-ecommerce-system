package vn.edu.hcmuaf.fit.bookstore.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import vn.edu.hcmuaf.fit.bookstore.db.QUERIES;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;

@Repository
public interface LogRepository extends JpaRepository<Log, Integer> {

}
