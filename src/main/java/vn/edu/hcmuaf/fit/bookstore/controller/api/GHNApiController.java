package vn.edu.hcmuaf.fit.bookstore.controller.api;

import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import vn.edu.hcmuaf.fit.bookstore.apighn.APIGHNConfig;

@Service
@RequestMapping("/api/ghn/calculate-shipping")
public class ShippingFeeController {
    private static final String GHN_TOKEN = APIGHNConfig.getToken();
    private static final int SHOP_ID = APIGHNConfig.getShopId();
    private static final int FROM_DISTRICT_ID = APIGHNConfig.getShopDistrictId();
    private static final String FROM_WARD_CODE = APIGHNConfig.getShopWardCode();

    @PostMapping

}
