package vn.edu.hcmuaf.fit.bookstore.exception;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.resource.NoResourceFoundException;

import java.util.Map;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(IllegalArgumentException.class)
    public Object handleIllegalArgument(IllegalArgumentException ex,
                                        HttpServletRequest request,
                                        Model model) {
        if (isApiRequest(request)) {
            return ResponseEntity
                    .status(HttpStatus.BAD_REQUEST)
                    .body(Map.of("error", ex.getMessage() != null ? ex.getMessage() : "Bad request"));
        }
        model.addAttribute("baoloi", ex.getMessage());
        return "layout/error/error";
    }

    private boolean isApiRequest(HttpServletRequest request) {
        return request.getRequestURI().startsWith("/api/");
    }

    @ExceptionHandler({InvoiceNotFoundException.class, ResourceNotFoundException.class})
    public Object handleNotFound(HttpServletRequest request) {
        if (isApiRequest(request)) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body(Map.of("error", "Resource not found"));
        }
        return "layout/error/404";
    }

    @ExceptionHandler(InvoiceAccessDeniedException.class)
    public Object handle403(HttpServletRequest request) {
        if (isApiRequest(request)) {
            return ResponseEntity
                    .status(HttpStatus.FORBIDDEN)
                    .body(Map.of("error", "Access denied"));
        }
        return "layout/error/403";
    }

    @ExceptionHandler(Exception.class)
    public Object handle500(Exception ex, HttpServletRequest request) {
        ex.printStackTrace(); // Print stack trace to diagnose root cause
        if (isApiRequest(request)) {
            return ResponseEntity
                    .status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", ex.getMessage() != null ? ex.getMessage() : "Server error"));
        }
        return "layout/error/500";
    }

}
