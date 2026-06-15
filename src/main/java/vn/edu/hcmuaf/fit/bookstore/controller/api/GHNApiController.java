package vn.edu.hcmuaf.fit.bookstore.controller.api;

import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import lombok.RequiredArgsConstructor;
import vn.edu.hcmuaf.fit.bookstore.integration.ghn.GHNConfig;
import vn.edu.hcmuaf.fit.bookstore.integration.ghn.GHNUtils;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Map;

@RestController
@RequestMapping("/api/ghn")
@RequiredArgsConstructor
public class GHNApiController {
    private final GHNConfig ghnConfig;
    private final GHNUtils ghnUtils;

    private final GHNConfig ghnConfig;
    private final GHNUtils ghnUtils;

    public GHNApiController(GHNConfig ghnConfig, GHNUtils ghnUtils) {
        this.ghnConfig = ghnConfig;
        this.ghnUtils = ghnUtils;
    }

    @GetMapping(value = "/provinces", produces = MediaType.APPLICATION_JSON_VALUE + ";charset=UTF-8")
    public String getProvinces() {
        try {
            JSONArray provinces = ghnUtils.getJSONArrayFromGHN("https://online-gateway.ghn.vn/shiip/public-api/master-data/province");
            JSONObject response = new JSONObject();
            response.put("data", provinces);
            return response.toString();
        } catch (Exception e) {
            return "{\"data\":[]}";
        }
    }

    @PostMapping(value = "/districts", produces = MediaType.APPLICATION_JSON_VALUE + ";charset=UTF-8")
    public String getDistricts(@RequestParam("province_id") int provinceId) {
        try {
            JSONObject body = new JSONObject().put("province_id", provinceId);
            JSONArray districts = ghnUtils.getJSONArrayFromGHNWithBody("https://online-gateway.ghn.vn/shiip/public-api/master-data/district", body);
            JSONObject response = new JSONObject();
            response.put("data", districts);
            return response.toString();
        } catch (Exception e) {
            return "{\"data\":[]}";
        }
    }

    @PostMapping(value = "/wards", produces = MediaType.APPLICATION_JSON_VALUE + ";charset=UTF-8")
    public String getWards(@RequestParam("district_id") int districtId) {
        try {
            JSONObject body = new JSONObject().put("district_id", districtId);
            JSONArray wards = ghnUtils.getJSONArrayFromGHNWithBody("https://online-gateway.ghn.vn/shiip/public-api/master-data/ward", body);
            JSONObject response = new JSONObject();
            response.put("data", wards);
            return response.toString();
        } catch (Exception e) {
            return "{\"data\":[]}";
        }
    }

    @PostMapping(value = "/calculate-shipping", produces = MediaType.APPLICATION_JSON_VALUE + ";charset=UTF-8")
    public String calculateShipping(@RequestBody Map<String, Object> payload) {
        try {
            int toDistrictId = Integer.parseInt(payload.get("toDistrictId").toString());
            String toWardCode = payload.get("toWardCode").toString();

            JSONObject body = new JSONObject();
            body.put("service_type_id", 2);
            body.put("insurance_value", 0);
            body.put("coupon", JSONObject.NULL);
            body.put("from_district_id", ghnConfig.getShopDistrictId());
            body.put("from_ward_code", ghnConfig.getShopWardCode());
            body.put("to_district_id", toDistrictId);
            body.put("to_ward_code", toWardCode);
            body.put("weight", 500);
            body.put("length", 20);
            body.put("width", 20);
            body.put("height", 20);

            URL url = new URL("https://online-gateway.ghn.vn/shiip/public-api/v2/shipping-order/fee");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            conn.setRequestProperty("Token", ghnConfig.getToken());
            conn.setRequestProperty("ShopId", String.valueOf(ghnConfig.getShopId()));
            conn.setRequestProperty("Content-Type", "application/json");

            try (OutputStream os = conn.getOutputStream()) {
                os.write(body.toString().getBytes("UTF-8"));
                os.flush();
            }

            StringBuilder json = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream()))) {
                String line;
                while ((line = reader.readLine()) != null) json.append(line);
            }

            JSONObject ghjResponse = new JSONObject(json.toString());
            JSONObject data = ghjResponse.optJSONObject("data");
            long fee = 30000;
            if (data != null) {
                fee = data.optLong("total");
            }

            JSONObject result = new JSONObject();
            result.put("fee", fee);
            return result.toString();
        } catch (Exception e) {
            e.printStackTrace();
            return "{\"fee\": 30000}";
        }
    }
}
