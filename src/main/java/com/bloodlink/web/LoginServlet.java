package com.bloodlink.web;

import com.bloodlink.dto.LoginDTO;
import com.bloodlink.model.User;
import com.bloodlink.service.AuthService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Nếu đã đăng nhập thì chuyển hướng
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("authUser") != null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            User u = authService.login(new LoginDTO(email, password));

            HttpSession session = req.getSession(true);
            session.setAttribute("authUser", u);
            session.setAttribute("role", u.getRole());

            String ctx = req.getContextPath();
            String role = u.getRole() == null ? "" : u.getRole().toLowerCase();
            String target;
            switch (role) {
                case "admin":
                    target = "/WEB-INF/views/dashboard/admin.jsp";
                    break;
                case "hospital":
                    target = "/WEB-INF/views/dashboard/hospital.jsp";
                    break;
                case "donor":
                default:
                    target = "/WEB-INF/views/dashboard/donor.jsp";
                    break;
            }
            // Forward nội bộ để hiển thị trang đúng vai trò
            req.getRequestDispatcher(target).forward(req, resp);
        } catch (RuntimeException ex) {
            req.setAttribute("error", ex.getMessage());
            req.setAttribute("email", email);
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
        }
    }
}
