package com.bloodlink.web.dashboard;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "RecipientDashboardServlet", urlPatterns = {"/recipient"})
public class RecipientDashboardServlet extends HttpServlet {
  @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {
    req.getRequestDispatcher("/WEB-INF/views/dashboard/recipient.jsp").forward(req, resp);
  }
}
