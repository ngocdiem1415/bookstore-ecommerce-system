package vn.edu.hcmuaf.fit.bookstore.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Publisher;
import vn.edu.hcmuaf.fit.bookstore.repository.PublisherRepository;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class PublisherService {
    private final PublisherRepository publisherRepository;

    public List<Publisher> findAll() {
        return publisherRepository.findAll();
    }

    public Publisher findById(Integer id) {
        return publisherRepository.findById(id).orElse(null);
    }

    @Transactional
    public Publisher create(String name, String phone, String address) {
        Publisher pub = new Publisher();
        pub.setPName(name);
        pub.setPPhone(phone);
        pub.setPAddress(address);
        log.info("Created publisher: {}", name);
        return publisherRepository.save(pub);
    }

    /**
     * Cập nhật nhà xuất bản.
     * REST: PUT /api/admin/suppliers/{id}
     */
    @Transactional
    public Publisher update(Integer id, String name, String phone, String address) {
        Publisher pub = publisherRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Publisher not found: " + id));
        pub.setPName(name);
        pub.setPPhone(phone);
        pub.setPAddress(address);
        log.info("Updated publisher ID={}: {}", id, name);
        return publisherRepository.save(pub);
    }

    /**
     * Xóa nhà xuất bản.
     * REST: DELETE /api/admin/suppliers/{id}
     */
    @Transactional
    public void delete(Integer id) {
        if (!publisherRepository.existsById(id))
            throw new RuntimeException("Publisher not found: " + id);
        publisherRepository.deleteById(id);
        log.info("Deleted publisher ID={}", id);
    }
}
