package com.bloodlink.web.api;

import com.bloodlink.dao.BloodBagDAO;
import com.bloodlink.model.BloodBag;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "BloodBagServlet", urlPatterns = {"/api/blood-bags"})
public class BloodBagServlet extends HttpServlet {
    private final BloodBagDAO dao = new BloodBagDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("available".equalsIgnoreCase(action)) {
            Long hospitalId = Long.parseLong(req.getParameter("hospitalId"));
            List<BloodBag> list = dao.findAvailableByHospital(hospitalId);
            resp.setContentType("application/json");
            resp.getWriter().write("[" + list.size() + "]");
            return;
        }
        if ("expiring".equalsIgnoreCase(action)) {
            int days = Integer.parseInt(req.getParameter("days"));
            resp.setContentType("application/json");
            resp.getWriter().write("[" + dao.findExpiringSoon(days).size() + "]");
            return;
        }
        resp.sendError(400, "Unknown action");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String bagCode = req.getParameter("bagCode");
        Long hospitalId = Long.parseLong(req.getParameter("hospitalId"));
        String bloodGroup = req.getParameter("bloodGroup");
        String component = req.getParameter("component");
        int volumeMl = Integer.parseInt(req.getParameter("volumeMl"));
        LocalDate collectionDate = LocalDate.parse(req.getParameter("collectionDate"));
        LocalDate expiryDate = LocalDate.parse(req.getParameter("expiryDate"));

        BloodBag bag = new BloodBag();
        bag.setBagCode(bagCode);
        bag.setHospitalId(hospitalId);
        bag.setBloodGroup(bloodGroup);
        bag.setComponent(component);
        bag.setVolumeMl(volumeMl);
        bag.setCollectionDate(collectionDate);
        bag.setExpiryDate(expiryDate);
        bag.setStatus("AVAILABLE");
        dao.save(bag);

        resp.setContentType("application/json");
        resp.getWriter().write("{\"ok\":true}");
    }
}


