package com.bloodlink.web.api;

import com.bloodlink.dao.DonorDAO;
import com.bloodlink.model.Donor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "DonorServlet", urlPatterns = {"/api/donors"})
public class DonorServlet extends HttpServlet {
    private final DonorDAO dao = new DonorDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String userId = req.getParameter("userId");
        String blood = req.getParameter("blood");
        resp.setContentType("application/json");
        if (userId != null) {
            Donor d = dao.findByUserId(Long.parseLong(userId));
            resp.getWriter().write(d == null ? "{}" : toJson(d));
            return;
        }
        if (blood != null) {
            List<Donor> list = dao.findByBloodGroup(blood);
            resp.getWriter().write(toJson(list));
            return;
        }
        resp.getWriter().write("[]");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("upsert".equalsIgnoreCase(action)) {
            Donor d = new Donor();
            String donorId = req.getParameter("donorId");
            if (donorId != null && !donorId.isBlank()) d.setDonorId(Long.parseLong(donorId));
            d.setUserId(Long.parseLong(req.getParameter("userId")));
            d.setFullName(req.getParameter("fullName"));
            String dob = req.getParameter("dob");
            d.setDob(dob == null || dob.isBlank() ? null : LocalDate.parse(dob));
            d.setGender(req.getParameter("gender"));
            d.setBloodGroup(req.getParameter("bloodGroup"));
            d.setPhone(req.getParameter("phone"));
            d.setAddress(req.getParameter("address"));
            Donor saved = dao.save(d);
            resp.setContentType("application/json");
            resp.getWriter().write(toJson(saved));
            return;
        }
        if ("delete".equalsIgnoreCase(action)) {
            String donorId = req.getParameter("donorId");
            if (donorId == null) { resp.sendError(400, "Missing donorId"); return; }
            dao.delete(Long.parseLong(donorId));
            resp.setContentType("application/json");
            resp.getWriter().write("{\"ok\":true}");
            return;
        }
        resp.sendError(400, "Unknown action");
    }

    private String toJson(Donor d) {
        StringBuilder sb = new StringBuilder("{");
        sb.append("\"donorId\":").append(d.getDonorId()).append(',')
          .append("\"userId\":").append(d.getUserId()).append(',')
          .append("\"fullName\":\"").append(escape(d.getFullName())).append("\",")
          .append("\"dob\":\"").append(d.getDob() == null ? "" : d.getDob().toString()).append("\",")
          .append("\"gender\":\"").append(escape(d.getGender())).append("\",")
          .append("\"bloodGroup\":\"").append(escape(d.getBloodGroup())).append("\",")
          .append("\"phone\":\"").append(escape(d.getPhone())).append("\",")
          .append("\"address\":\"").append(escape(d.getAddress())).append("\"")
          .append('}');
        return sb.toString();
    }

    private String toJson(List<Donor> list) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < list.size(); i++) {
            if (i > 0) sb.append(',');
            sb.append(toJson(list.get(i)));
        }
        sb.append(']');
        return sb.toString();
    }

    private static String escape(String s) {
        return s == null ? "" : s.replace("\\", "\\\\").replace("\"", "\\\"");
    }
}


