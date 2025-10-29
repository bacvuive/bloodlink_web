package com.bloodlink.web;

import com.bloodlink.dto.RegisterDTO;
import com.bloodlink.model.User;
import com.bloodlink.service.AuthService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Nếu đã đăng nhập thì chuyển hướng
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("authUser") != null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String bloodType = req.getParameter("bloodType");

        // Validate password confirmation
        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Mật khẩu xác nhận không khớp.");
            req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
            return;
        }

        RegisterDTO dto = new RegisterDTO();
        dto.fullName = fullName;
        dto.email = email;
        dto.phone = phone;
        dto.password = password;
        dto.bloodType = bloodType; // có thể để trống
        dto.role = "DONOR"; // Mặc định là DONOR

        try {
            User u = authService.register(dto);

            // Login automatically after registration
            HttpSession session = req.getSession(true);
            session.setAttribute("authUser", u);
            session.setAttribute("role", u.getRole());

            String ctx = req.getContextPath();
            resp.sendRedirect(ctx + "/modern-dashboard");
        } catch (RuntimeException ex) {
            req.setAttribute("error", ex.getMessage());
            req.setAttribute("form", dto);
            req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
        }
    }
}
