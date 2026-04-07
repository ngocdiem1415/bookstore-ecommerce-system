package vn.edu.hcmuaf.fit.bookstore.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vn.edu.hcmuaf.fit.bookstore.dto.BookFilterRequest;
import vn.edu.hcmuaf.fit.bookstore.dto.BookFilterResponse;
import vn.edu.hcmuaf.fit.bookstore.entity.Book;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.service.BookService;
import vn.edu.hcmuaf.fit.bookstore.service.LogService;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/books")
@RequiredArgsConstructor
public class FilterOfListBook {
    private final BookService bookService;
    private final LogService logService;

    @GetMapping("/filter")
    public Map<String, Object> filterProducts(@ModelAttribute BookFilterRequest filter,
                                              HttpServletRequest request,
                                              HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        String sessionId = (session != null) ? session.getId() : null;
        String ip = request.getRemoteAddr();
        String findWord = request.getParameter("find");
        String pageStr = request.getParameter("page");
        System.out.println(filter.getPublisher()+";"+filter.getCategory()+";"+filter.getFirstPrice()+";"
                +filter.getSecondPrice()+";"+filter.getRating()+";"+filter.getSort()+";"+findWord+";"+ pageStr);
        try {
            int page = (pageStr != null) ? Integer.parseInt(pageStr) : 1 ;
            int maxItems = Integer.parseInt(request.getParameter("maxItems"));
            // Tính toán offset
            int offset = (page - 1) * maxItems;
            List<Book> productList = bookService.listProductsTest(
                    maxItems,
                    offset,
                    filter.getPublisher(),
                    filter.getCategory(),
                    filter.getFirstPrice(),
                    filter.getSecondPrice(),
                    filter.getRating(),
                    filter.getSort(),
                    findWord);

            int totalItems = bookService.totalBooks();
            int totalItemsOnPage = productList.size();

            Log log = new Log(userId, sessionId, ip, LogLevel.INFO, "book", "FILTER_BOOKS", false, filter.toString(), "Returned: " + totalItemsOnPage + " / " + totalItems + " books");
            if (filter.getFind() != null) {
                logService.insert(log);
            }
            List<BookFilterResponse> dtoList = productList.stream()
                    .map(bookService::convertToDTO)
                    .toList();

            result.put("products", dtoList);
            result.put("totalItems", totalItems);
            result.put("totalItemsOnPage", dtoList.size());
        } catch (Exception e) {
            e.printStackTrace();
            Log log = new Log(userId, sessionId, ip, LogLevel.WARNING,"book", "FILTER_BOOKS_FAIL", false,"Request error: " + request.getQueryString(),e.getMessage());
            logService.insert(log);
            result.put("error", "Lỗi: " + e.getMessage());
        }
        return result;
    }
}
