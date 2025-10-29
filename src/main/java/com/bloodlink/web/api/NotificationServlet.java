package com.bloodlink.web.api;

import com.bloodlink.dao.NotificationDAO;
import com.bloodlink.model.Notification;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "NotificationServlet", urlPatterns = {"/api/notifications"})
public class NotificationServlet extends HttpServlet {
    private final NotificationDAO dao = new NotificationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String uid = req.getParameter("userId");
        boolean unread = "true".equalsIgnoreCase(req.getParameter("unread"));
        if (uid == null) { resp.sendError(400, "Missing userId"); return; }
        List<Notification> list = dao.findByUser(Long.parseLong(uid), unread);
        resp.setContentType("application/json");
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < list.size(); i++) {
            Notification n = list.get(i);
            sb.append('{')
              .append("\"id\":").append(n.getId()).append(',')
              .append("\"type\":\"").append(n.getType()).append("\",")
              .append("\"message\":\"").append(escape(n.getContent())).append("\",")
              .append("\"isRead\":").append(Boolean.TRUE.equals(n.getIsRead()) ? "true" : "false")
              .append('}');
            if (i < list.size() - 1) sb.append(',');
        }
        sb.append(']');
        resp.getWriter().write(sb.toString());
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("mark-read".equalsIgnoreCase(action)) {
            String id = req.getParameter("id");
            if (id == null) { resp.sendError(400, "Missing id"); return; }
            Notification n = dao.findById(Long.parseLong(id));
            if (n == null) { resp.sendError(404); return; }
            n.setIsRead(true);
            dao.save(n);
            resp.setContentType("application/json");
            resp.getWriter().write("{\"ok\":true}");
            return;
        }
        resp.sendError(400, "Unknown action");
    }

    private static String escape(String s) {
        return s == null ? "" : s.replace("\\", "\\\\").replace("\"", "\\\"");
    }
}


