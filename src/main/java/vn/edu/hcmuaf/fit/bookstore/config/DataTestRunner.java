package vn.edu.hcmuaf.fit.bookstore.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.repository.BookRepository;
import vn.edu.hcmuaf.fit.bookstore.service.BookService;

import java.util.List;

@Component
public class DataTestRunner implements CommandLineRunner {

    @Autowired
    private BookService bookService;

    @Autowired
    private BookRepository bookRepository;

    @Override
    @Transactional
    public void run(String... args) throws Exception {
//        int testId = 1; // Chọn một ID sách tồn tại trong DB của bạn
//
//        // 1. Kiểm tra Query Native trực tiếp
//        var stockInterface = bookRepository.getBookStockById(testId);
//        if (stockInterface != null) {
//            System.out.println(">>> Dữ liệu từ Repository (Interface Projection):");
//            System.out.println("ID: " + stockInterface.getBId());
//            System.out.println("Tổng nhập: " + stockInterface.getTotalImported());
//            System.out.println("Tổng bán: " + stockInterface.getTotalSold());
//            System.out.println("Tồn kho: " + stockInterface.getStockRemaining());
//        } else {
//            System.out.println(">>> Không tìm thấy thông tin kho cho Book ID: " + testId);
//        }
//
//        try {
//            List<Book> book = bookRepository.newBooks(5);
//            if (book != null) {
////                 book = bookService.mapOtherBean(book);
////
////                System.out.println(">>> Dữ liệu Entity sau khi map:");
//                System.out.println(book.toString());
//            }
//        } catch (Exception e) {
//            System.err.println("Lỗi khi mapping: " + e.getMessage());
//            e.printStackTrace();
//        }
    }
}
