package vn.edu.hcmuaf.fit.bookstore.controller.cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;


import java.io.IOException;
import java.io.PrintWriter;


@Controller
@RequiredArgsConstructor
public class ProcessCheckoutController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String selected = request.getParameter("selectedVariants");

        if (selected != null && !selected.equals("")) {
            HttpSession session = request.getSession();
            session.setAttribute("selectedVariants", selected);

            response.sendRedirect(request.getContextPath() + "/checkout"); // Chuyển sang xử lý trang thanh toán
        } else {
            // Nếu không có sản phẩm nào được chọn, trả về thông báo lỗi
            response.setContentType("text/plain");
            PrintWriter out = response.getWriter();
            out.write("Không có sản phẩm nào được chọn để thanh toán.");
            out.flush();
            out.close();
        }

    }
}