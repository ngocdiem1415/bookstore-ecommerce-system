package vn.edu.hcmuaf.fit.bookstore.integration.cloudinary;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import java.io.IOException;
import java.util.Map;

@Slf4j
@Service
@RequiredArgsConstructor
public class ImageUploadService {

    private final Cloudinary cloudinary;

    public String upload(MultipartFile file) throws IOException {
        Map<?, ?> result = cloudinary.uploader().upload(
                file.getBytes(),
                ObjectUtils.asMap(
                        "folder", "bookstore/products",  // Lưu vào folder products
                        "resource_type", "image"
                )
        );
        String url = (String) result.get("secure_url");
        log.debug("Cloudinary upload success: {}", url);
        return url;
    }

    /**
     * Xóa ảnh trên Cloudinary theo public_id.
     * (Dùng khi muốn dọn dẹp ảnh cũ — hiện tại optional)
     * @param publicId ID ảnh trên Cloudinary (lấy từ URL)
     */
    public void delete(String publicId) {
        try {
            cloudinary.uploader().destroy(publicId, ObjectUtils.emptyMap());
            log.debug("Cloudinary deleted: {}", publicId);
        } catch (Exception e) {
            log.warn("Failed to delete Cloudinary image: {}", publicId, e);
        }
    }

    public String uploadImage(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            return "https://res.cloudinary.com/dh90ponfw/image/upload/v1736864014/defaultavatar.jpg";
        }
        try {
            Map uploadResult = cloudinary.uploader().upload(file.getBytes(), ObjectUtils.emptyMap());
            return uploadResult.get("url").toString();
        } catch (IOException e) {
            e.printStackTrace();
            return "https://res.cloudinary.com/dh90ponfw/image/upload/v1736864014/defaultavatar.jpg";
        }
    }


}