package vn.edu.hcmuaf.fit.bookstore.controller.api;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import vn.edu.hcmuaf.fit.bookstore.dto.request.BookFilterRequestDTO;
import vn.edu.hcmuaf.fit.bookstore.entity.Log;
import vn.edu.hcmuaf.fit.bookstore.entity.LogLevel;
import vn.edu.hcmuaf.fit.bookstore.service.BookService;
import vn.edu.hcmuaf.fit.bookstore.service.LogService;

import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/api/books")
@RequiredArgsConstructor
public class BookApiController {
    private final BookService bookService;
    private final LogService logService;

    @GetMapping("/filter")
    public ResponseEntity<Map<String, Object>> filterProducts(
            @ModelAttribute BookFilterRequestDTO filter,
            @RequestParam(name = "page", defaultValue = "1") int page,
            @RequestParam(name = "maxItems", defaultValue = "10") int maxItems,
            @RequestParam(name = "find", required = false) String findWord,
            HttpServletRequest request,
            HttpSession session) {

        try {
            Map<String, Object> result = bookService.getFilteredBooks(filter, page, maxItems, findWord);

            // Xử lý ghi log (tốt nhất sau này nên dùng AOP để tách hoàn toàn khỏi đây)
            if (findWord != null && !findWord.trim().isEmpty()) {
                saveLog(session, request, filter.toString(), "Returned: " + result.get("totalItemsOnPage") + " / " + result.get("totalItems") + " books");
            }

            return ResponseEntity.ok(result);
        } catch (Exception e) {
            log.error("Exception in BookApiController:", e);
            saveErrorLog(session, request, filter.toString(), e.getMessage());
            return ResponseEntity.internalServerError().body(Map.of("error", "Đã có lỗi xảy ra thuộc về phía máy chủ: " + e.getMessage()));
        }

    }

    private void saveLog(HttpSession session, HttpServletRequest request, String requestValue, String responseValue) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        String sessionId = (session != null) ? session.getId() : null;
        String ip = request.getRemoteAddr();
        Log logEntity = new Log(userId, sessionId, ip, LogLevel.INFO, "book", "FILTER_BOOKS", false, requestValue, responseValue);
        logService.insert(logEntity);
    }

    private void saveErrorLog(HttpSession session, HttpServletRequest request, String requestValue, String errorMsg) {
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        String sessionId = (session != null) ? session.getId() : null;
        String ip = request.getRemoteAddr();
        Log logEntity = new Log(userId, sessionId, ip, LogLevel.WARNING, "book", "FILTER_BOOKS_FAIL", false, "Request error: " + requestValue, errorMsg);
        logService.insert(logEntity);
    }
}