package com.bloodlink.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Set;

@WebFilter("/*")
public class AuthFilter implements Filter {

    // Những path public không cần đăng nhập
    private static final Set<String> PUBLIC = Set.of(
        "/", "/home",
        "/login", "/register", "/logout",
        "/assets/", "/css/", "/js/", "/img/", "/picture/",
        "/webjars/", "/favicon.ico"
    );

    private boolean isPublic(String path) {
        if (path == null || path.isEmpty()) return true;
        // match chính xác
        if (PUBLIC.contains(path)) return true;
        // match theo prefix static
        for (String p : PUBLIC) {
            if (p.endsWith("/") && path.startsWith(p)) return true;
        }
        return false;
    }

    // Những prefix cần đăng nhập
    private static final String[] PROTECTED_PREFIXES = {
        "/donor", "/hospital", "/admin",
        "/profile", "/security", "/notifications"
    };

    private boolean needLogin(String path) {
        if (path == null) return false;
        for (String p : PROTECTED_PREFIXES) {
            if (path.startsWith(p)) return true;
        }
        return false;
    }

    @Override public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  req  = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        String ctx  = req.getContextPath();
        String path = req.getRequestURI().substring(ctx.length()); // path bắt đầu bằng "/"

        if (isPublic(path)) {
            chain.doFilter(request, response);
            return;
        }

        if (needLogin(path)) {
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute("authUser") == null) {
                resp.sendRedirect(ctx + "/login?next=" + path);
                return;
            }
        }

        chain.doFilter(request, response);
    }
}
