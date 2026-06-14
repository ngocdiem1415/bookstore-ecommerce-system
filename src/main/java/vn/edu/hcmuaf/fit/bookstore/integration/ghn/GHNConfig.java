package vn.edu.hcmuaf.fit.bookstore.integration.ghn;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Component
@ConfigurationProperties(prefix = "ghn")
@Getter
@Setter
public class GHNConfig {
    private String token;
    private Integer shopId;
    private String shopAddress;
    private Integer shopProvinceId = 202;
    private Integer shopDistrictId;
    private String shopWardCode;
}
