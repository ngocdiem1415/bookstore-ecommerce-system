package vn.edu.hcmuaf.fit.bookstore.integration.vnpay;
import java.io.IOException;
import java.io.InputStream;
import java.util.*;

public class VNPayConfig {
    private static final Properties properties = new Properties();

    static {
        try (InputStream input =
                     VNPayConfig.class.getClassLoader()
                             .getResourceAsStream("vnpay.properties")) {

            if (input == null) {
                throw new RuntimeException("Cannot find db.properties");
            }

            properties.load(input);

        } catch (IOException e) {
            throw new RuntimeException("Failed to load VNPay config", e);
        }
    }

    public static String getTmnCode() {
        return properties.getProperty("vnp_TmnCode");
    }

    public static String getHashSecret() {
        return properties.getProperty("vnp_HashSecret");
    }

    public static String getVnpUrl() {
        return properties.getProperty("vnp_Url");
    }

    public static String getReturnUrl() {
        return properties.getProperty("vnp_ReturnUrl");
    }
}
