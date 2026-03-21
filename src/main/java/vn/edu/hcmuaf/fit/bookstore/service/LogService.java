package vn.edu.hcmuaf.fit.bookstore.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.repository.LogRepository;

@Service
public class LogService {
    @Autowired
    private LogRepository logRepository;

    public void insert(Log log) {
       logRepository.save(log);
    }
}
