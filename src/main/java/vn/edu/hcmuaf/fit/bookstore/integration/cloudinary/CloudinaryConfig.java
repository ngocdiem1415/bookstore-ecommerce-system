package vn.edu.hcmuaf.fit.bookstore.integration.cloudinary;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.util.Map;
import java.util.Properties;

public class CloudinaryConfig {

    private static Properties properties = new Properties();

    static {
        try (InputStream inputStream = CloudinaryConfig.class.getClassLoader().getResourceAsStream("cloudinary.Properties")) {
            if (inputStream != null) {
                properties.load(inputStream);
            }
        } catch (Exception e) {
            System.err.println("Failed to load cloundinary.properties file: " + e.getMessage());
        }
    }

    public static Cloudinary getCloudinary() {
        return new Cloudinary(ObjectUtils.asMap(
                "cloud_name", properties.getProperty("cloud_name"),
                "api_key", properties.getProperty("api_key"),
                "api_secret", properties.getProperty("api_secret")));
    }

    public static String getUrl(MultipartFile filePart) throws IOException {
        if (filePart != null && !filePart.isEmpty()) {
            File tempFile = Files.createTempFile("upload_", filePart.getOriginalFilename()).toFile();

            try {
                filePart.transferTo(tempFile);

                Map<String, Object> uploadResult = getCloudinary().uploader().upload(tempFile, ObjectUtils.emptyMap());
                return uploadResult.get("url").toString();
            } catch (Exception e) {
                e.printStackTrace();
                return "https://res.cloudinary.com/dh90ponfw/image/upload/v1736864014/defaultavatar.jpg";
            } finally {
                if (tempFile.exists()) {
                    tempFile.delete();
                }
            }
        }
        return "https://res.cloudinary.com/dh90ponfw/image/upload/v1736864014/defaultavatar.jpg";
    }
}
