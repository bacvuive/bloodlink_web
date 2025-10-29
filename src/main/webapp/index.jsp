<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // Redirect to modern dashboard if logged in, otherwise to login
    if (session != null && session.getAttribute("authUser") != null) {
        response.sendRedirect(request.getContextPath() + "/modern-dashboard");
    } else {
        response.sendRedirect(request.getContextPath() + "/login");
    }
%>
