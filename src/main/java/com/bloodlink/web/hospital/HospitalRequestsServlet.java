package com.bloodlink.web.hospital;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "HospitalRequestsServlet", urlPatterns = {"/hospital/requests", "/hospital/requests/*", "/hospital/requests-create"})
public class HospitalRequestsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "";

        // Forward tới trang tạo yêu cầu (hỗ trợ cả /hospital/requests-create)
        if (path.endsWith("/create") || "/create".equalsIgnoreCase(req.getParameter("view")) || req.getServletPath().endsWith("/hospital/requests-create")) {
            // Truyền các tham số gợi ý từ link donor list
            if (req.getParameter("pref_blood") != null) {
                req.setAttribute("pref_blood", req.getParameter("pref_blood"));
            }
            if (req.getParameter("assign_donor") != null) {
                req.setAttribute("assign_donor", req.getParameter("assign_donor"));
            }
            req.getRequestDispatcher("/WEB-INF/views/hospital/requests/create.jsp").forward(req, resp);
            return;
        }

        // Mặc định: danh sách yêu cầu
        req.getRequestDispatcher("/WEB-INF/views/hospital/requests/list.jsp").forward(req, resp);
    }
}


