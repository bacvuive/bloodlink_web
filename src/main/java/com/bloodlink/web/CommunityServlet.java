package com.bloodlink.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name="CommunityServlet", urlPatterns={"/community"})
public class CommunityServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // tab = chat|channels|feed|events|resources|rank|qa|gallery
        String tab = req.getParameter("tab");
        if (tab == null || tab.isBlank()) tab = "chat";
        req.setAttribute("tab", tab);
        req.getRequestDispatcher("/WEB-INF/views/community/index.jsp").forward(req, resp);
    }
}
