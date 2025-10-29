package com.bloodlink.web.api;

import com.bloodlink.model.BloodRequest;
import com.bloodlink.service.BloodRequestService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "BloodRequestServlet", urlPatterns = {"/api/blood-requests"})
public class BloodRequestServlet extends HttpServlet {
    private final BloodRequestService service = new BloodRequestService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String action = req.getParameter("action");
        resp.setContentType("application/json");
        if ("incoming".equalsIgnoreCase(action)) {
            Long toHospitalId = parseLong(req.getParameter("toHospitalId"));
            var list = service.listPending();
            // Lọc theo toHospitalId nếu cung cấp
            if (toHospitalId != null) {
                list = list.stream().filter(r -> toHospitalId.equals(r.getToHospitalId())).toList();
            }
            StringBuilder sb = new StringBuilder("[");
            for (int i=0;i<list.size();i++) {
                var r = list.get(i);
                sb.append('{')
                  .append("\"id\":").append(r.getRequestId()).append(',')
                  .append("\"fromHospitalId\":").append(r.getFromHospitalId()).append(',')
                  .append("\"toHospitalId\":").append(r.getToHospitalId()==null?"null":r.getToHospitalId()).append(',')
                  .append("\"bloodGroup\":\"").append(r.getBloodGroup()).append("\",")
                  .append("\"component\":\"").append(r.getComponent()).append("\",")
                  .append("\"quantity\":").append(r.getQuantity()).append(',')
                  .append("\"status\":\"").append(r.getStatus()).append("\"")
                  .append('}');
                if (i<list.size()-1) sb.append(',');
            }
            sb.append(']');
            resp.getWriter().write(sb.toString());
            return;
        }
        if ("broadcast".equalsIgnoreCase(action)) {
            String region = req.getParameter("region");
            var list = service.listBroadcastByRegion(region==null?"":region);
            StringBuilder sb = new StringBuilder("[");
            for (int i=0;i<list.size();i++) {
                var r = list.get(i);
                sb.append('{')
                  .append("\"id\":").append(r.getRequestId()).append(',')
                  .append("\"fromHospitalId\":").append(r.getFromHospitalId()).append(',')
                  .append("\"toHospitalId\":").append(r.getToHospitalId()==null?"null":r.getToHospitalId()).append(',')
                  .append("\"bloodGroup\":\"").append(r.getBloodGroup()).append("\",")
                  .append("\"component\":\"").append(r.getComponent()).append("\",")
                  .append("\"quantity\":").append(r.getQuantity()).append(',')
                  .append("\"status\":\"").append(r.getStatus()).append("\"")
                  .append('}');
                if (i<list.size()-1) sb.append(',');
            }
            sb.append(']');
            resp.getWriter().write(sb.toString());
            return;
        }
        resp.getWriter().write("[]");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("create".equalsIgnoreCase(action)) {
            Long fromHospitalId = parseLong(req.getParameter("fromHospitalId"));
            Long toHospitalId = parseLong(req.getParameter("toHospitalId"));
            String bloodGroup = req.getParameter("bloodGroup");
            String component = req.getParameter("component");
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            BloodRequest created = service.createRequest(fromHospitalId, toHospitalId, bloodGroup, component, quantity);
            resp.setContentType("application/json");
            resp.getWriter().write("{\"requestId\":" + created.getRequestId() + "}");
            return;
        }
        if ("accept".equalsIgnoreCase(action)) {
            Long id = parseLong(req.getParameter("id"));
            Long toHospitalId = parseLong(req.getParameter("toHospitalId"));
            Long actorUserId = parseLong(req.getParameter("actor"));
            String note = req.getParameter("note");
            BloodRequest updated = service.accept(id, toHospitalId, actorUserId, note);
            resp.setContentType("application/json");
            resp.getWriter().write(updated == null ? "{}" : "{\"status\":\"" + updated.getStatus() + "\"}");
            return;
        }
        if ("reject".equalsIgnoreCase(action)) {
            Long id = parseLong(req.getParameter("id"));
            Long actorUserId = parseLong(req.getParameter("actor"));
            String note = req.getParameter("note");
            BloodRequest updated = service.reject(id, actorUserId, note);
            resp.setContentType("application/json");
            resp.getWriter().write(updated == null ? "{}" : "{\"status\":\"" + updated.getStatus() + "\"}");
            return;
        }
        if ("complete".equalsIgnoreCase(action)) {
            Long id = parseLong(req.getParameter("id"));
            Long actorUserId = parseLong(req.getParameter("actor"));
            String note = req.getParameter("note");
            BloodRequest updated = service.complete(id, actorUserId, note);
            resp.setContentType("application/json");
            resp.getWriter().write(updated == null ? "{}" : "{\"status\":\"" + updated.getStatus() + "\"}");
            return;
        }
        resp.sendError(400, "Unknown action");
    }

    private Long parseLong(String s) {
        try { return s == null ? null : Long.parseLong(s); } catch (Exception e) { return null; }
    }
}


