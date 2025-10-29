package com.bloodlink.web.api;

import com.bloodlink.model.User;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Map;

/**
 * Simple JSON chatbot endpoint.
 * Map trong/ngoài đều có kiểu rõ ràng -> hết cảnh báo unchecked conversion.
 * Đã đăng ký servlet trong web.xml -> KHÔNG dùng @WebServlet ở đây.
 */
public class ChatServlet extends HttpServlet {

    private static final ObjectMapper MAPPER = new ObjectMapper()
            .configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false)
            .setSerializationInclusion(JsonInclude.Include.NON_NULL);

    // Bật CORS nếu bạn cần gọi từ front-end khác origin
    private static final boolean ENABLE_CORS = true;

    /* ------------ Models ------------ */
    public static class ChatRequest {
        public String message;
        public Map<String, Object> meta;
    }
    public static class ChatResponse {
        public String reply;
        public String userName;
        public String role;
        public Map<String, Object> echo; // echo lại meta nếu cần
    }

    /* ------------ Utils ------------ */
    private void applyCors(HttpServletRequest req, HttpServletResponse resp) {
        if (!ENABLE_CORS) return;
        // Cho phép origin hiện tại; bạn có thể thay bằng domain cụ thể để an toàn hơn
        String origin = req.getHeader("Origin");
        if (origin == null || origin.isBlank()) origin = "*";
        resp.setHeader("Access-Control-Allow-Origin", origin);
        resp.setHeader("Vary", "Origin");
        resp.setHeader("Access-Control-Allow-Methods", "GET,POST,OPTIONS");
        resp.setHeader("Access-Control-Allow-Headers", "Content-Type,Authorization");
        resp.setHeader("Access-Control-Allow-Credentials", "true");
    }

    private void writeJson(HttpServletResponse resp, int status, Object body) throws IOException {
        resp.setStatus(status);
        resp.setCharacterEncoding(StandardCharsets.UTF_8.name());
        resp.setContentType("application/json; charset=UTF-8");
        MAPPER.writeValue(resp.getOutputStream(), body);
    }

    /* ------------ Handlers ------------ */

    @Override
    protected void doOptions(HttpServletRequest req, HttpServletResponse resp) {
        applyCors(req, resp);
        resp.setStatus(HttpServletResponse.SC_NO_CONTENT);
    }

    // Health-check / ping
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        applyCors(req, resp);
        ChatResponse ok = new ChatResponse();
        ok.reply = "BloodLink Chat API ready.";
        writeJson(resp, HttpServletResponse.SC_OK, ok);
    }

    // Nhận message JSON: { "message": "...", "meta": { ... } }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        applyCors(req, resp);

        // Đảm bảo UTF-8
        req.setCharacterEncoding(StandardCharsets.UTF_8.name());

        ChatRequest input;
        try {
            input = MAPPER.readValue(req.getInputStream(), ChatRequest.class);
        } catch (Exception e) {
            ChatResponse err = new ChatResponse();
            err.reply = "Payload không hợp lệ. Hãy gửi JSON dạng {\"message\": \"...\"}.";
            writeJson(resp, HttpServletResponse.SC_BAD_REQUEST, err);
            return;
        }

        String msg = (input == null || input.message == null) ? "" : input.message.trim();

        // Lấy thông tin user từ session (nếu có) để bot phản hồi cá nhân hoá
        User u = null;
        if (req.getSession(false) != null) {
            Object o = req.getSession(false).getAttribute("authUser");
            if (o instanceof User) u = (User) o;
        }

        // Trả lời rất cơ bản (placeholder). Bạn có thể thay bằng logic thực
        String reply;
        if (msg.isEmpty()) {
            reply = "Xin chào! Bạn cần hỗ trợ gì về hiến máu, tạo yêu cầu khẩn cấp, hay tìm người hiến gần bạn?";
        } else if (containsAny(msg, "hiến", "donate", "đăng ký hiến")) {
            reply = "Bạn có thể đăng ký hiến máu tại mục “Đăng ký” hoặc vào trang Donor. Nếu cần, mình hướng dẫn chi tiết quy trình nhé!";
        } else if (containsAny(msg, "cần máu", "khẩn cấp", "request")) {
            reply = "Để tạo yêu cầu khẩn cấp, hãy đăng nhập tài khoản Bệnh viện/Người bệnh và vào mục Tạo yêu cầu.";
        } else if (containsAny(msg, "bản đồ", "địa điểm", "trung tâm", "center", "map")) {
            reply = "Bản đồ hiến máu nằm ở mục “Bản đồ máu”. Bạn có thể lọc theo tỉnh/thành và xem chỉ đường.";
        } else {
            reply = "Mình đã nhận: “" + msg + "”. Bạn có thể hỏi về đăng ký hiến, tạo yêu cầu, hoặc địa điểm hiến máu gần bạn.";
        }

        ChatResponse out = new ChatResponse();
        out.reply = reply;
        if (u != null) {
            out.userName = u.getUsername();
            //out.role = u.getRole();
        }
        out.echo = input.meta;

        writeJson(resp, HttpServletResponse.SC_OK, out);
    }

    private static boolean containsAny(String text, String... kws) {
        String t = text.toLowerCase();
        for (String k : kws) {
            if (t.contains(k.toLowerCase())) return true;
        }
        return false;
        }
}
