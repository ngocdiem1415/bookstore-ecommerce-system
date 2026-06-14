package vn.edu.hcmuaf.fit.bookstore.integration.ghn;

import lombok.RequiredArgsConstructor;
import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.stereotype.Component;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

@Component
@RequiredArgsConstructor
public class GHNUtils {
    private final GHNConfig config;

    public JSONArray getJSONArrayFromGHN(String urlStr) throws IOException {
        HttpURLConnection conn = openConnection(urlStr, "GET");

        JSONObject response = readJson(conn);
        return response.getJSONArray("data");
    }

    public JSONArray getJSONArrayFromGHNWithBody(String urlStr, JSONObject body) throws IOException {
        HttpURLConnection conn = openConnection(urlStr, "POST");
        conn.setDoOutput(true);
        conn.setRequestProperty("Content-Type", "application/json");

        try (OutputStream os = conn.getOutputStream()) {
            os.write(body.toString().getBytes(StandardCharsets.UTF_8));
            os.flush();
        }

        JSONObject response = readJson(conn);
        return response.getJSONArray("data");
    }

    public HttpURLConnection openConnection(String urlStr, String method) throws IOException {
        URL url = new URL(urlStr);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod(method);
        conn.setRequestProperty("Token", config.getToken());
        return conn;
    }

    private JSONObject readJson(HttpURLConnection conn) throws IOException {
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream()))) {
            StringBuilder json = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                json.append(line);
            }
            return new JSONObject(json.toString());
        }
    }
}
