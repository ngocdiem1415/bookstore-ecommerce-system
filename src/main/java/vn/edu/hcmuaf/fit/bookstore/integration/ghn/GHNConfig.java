package vn.edu.hcmuaf.fit.bookstore.integration.ghn;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
public class GHNConfig {

    @Value("${ghn.token}")
    private String token;

    @Value("${ghn.shop-id}")
    private int shopId;

    @Value("${ghn.shop-address}")
    private String shopAddress;

    @Value("${ghn.shop-province-id}")
    private int shopProvinceId;

    @Value("${ghn.shop-district-id}")
    private int shopDistrictId;

    @Value("${ghn.shop-ward-code}")
    private String shopWardCode;

    public String getToken() {
        return token;
    }

    public int getShopId() {
        return shopId;
    }

    public String getShopAddress() {
        return shopAddress;
    }

    public int getShopProvinceId() {
        return shopProvinceId;
    }

    public int getShopDistrictId() {
        return shopDistrictId;
    }

    public String getShopWardCode() {
        return shopWardCode;
    }
}
