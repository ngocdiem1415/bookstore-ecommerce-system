package vn.edu.hcmuaf.fit.bookstore;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.jdbc.autoconfigure.DataSourceAutoConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;
import vn.edu.hcmuaf.fit.bookstore.service.EmailService;

@SpringBootApplication
@EnableJpaAuditing
public class BookstoreApplication {

    public static void main(String[] args) {
        SpringApplication.run(BookstoreApplication.class, args);
    }

//    @Bean
//    CommandLineRunner testMailOnStart(EmailService mailService) {
//        return args -> {
//            System.out.println("Đang gửi mail test...");
//            mailService.sendVerificationCode("22130038@st.hcmuaf.edu.vn", "999888");
//            System.out.println("Đã gửi mail xong!");
//        };
//    }
}
