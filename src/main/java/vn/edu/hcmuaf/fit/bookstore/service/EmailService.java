package vn.edu.hcmuaf.fit.bookstore.service;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import java.io.UnsupportedEncodingException;

@Service
@RequiredArgsConstructor
public class EmailService {
    private final JavaMailSender mailSender;

    @Value("${spring.mail.username}")
    private String fromEmail;

    public void sendVerificationCode(String toEmail, String code) {
        String subject = "Xác minh tài khoản";

        String content = "<div style='font-family: Arial, sans-serif; max-width: 500px; margin: 0 auto; padding: 20px; border: 1px solid #ddd; border-radius: 8px; text-align: center;'>" +
                "<h2 style='color: #d35400;'> Mã xác minh tài khoản </h2>" +
                "<p>Chào bạn, Mã xác minh tài khoản Bookstore của bạn là:</p>" +
                "<p style='font-size: 24px; font-weight: bold; color: #4B908E; background: #f8f9fa; padding: 10px 20px; display: inline-block; border-radius: 5px;'>" + code + "</p>" +
                "<p>Mã có hiệu lực trong vòng <strong>2 phút</strong>.</p>" +
                "<p style='margin-top: 20px; font-size: 14px; color: #888;'>Trân trọng,<br><strong>Đội ngũ BookStore</strong></p>" +
                "</div>";

        try {
            sendHtmlEmail(toEmail, subject, content);
        } catch (MessagingException | UnsupportedEncodingException e) {
            // Log lỗi hoặc ném custom exception
            throw new RuntimeException("Lỗi khi gửi email xác nhận: " + e.getMessage());
        }
    }

    private void sendHtmlEmail(String to, String subject, String htmlContent)
            throws MessagingException, UnsupportedEncodingException {

        MimeMessage message = mailSender.createMimeMessage();

        // MimeMessageHelper giúp xử lý nội dung HTML và Encoding dễ dàng hơn
        MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");

        helper.setFrom(fromEmail, "BookStore");
        helper.setTo(to);
        helper.setSubject(subject);
        helper.setText(htmlContent, true); // Tham số true để hiểu đây là HTML

        mailSender.send(message);
    }
}
