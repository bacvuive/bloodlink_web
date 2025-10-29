package com.bloodlink.filter;

import com.bloodlink.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * Cấp dữ liệu nhẹ cho header: danh sách thông báo + số chưa đọc.
 * Không phụ thuộc compile-time vào NotificationDAO (gọi qua reflection nếu có).
 */
@WebFilter("/*")
public class BaseHeaderDataFilter implements Filter {
  @Override
  public void doFilter(ServletRequest rq, ServletResponse rs, FilterChain chain)
      throws IOException, ServletException {

    HttpServletRequest req = (HttpServletRequest) rq;
    HttpSession session = req.getSession(false);

    // Mặc định: không có thông báo
    req.setAttribute("headerNotifications", new ArrayList<>());
    req.setAttribute("unreadNotificationsCount", 0);

    if (session != null) {
      Object userObj = session.getAttribute("authUser");
      if (userObj instanceof User u) {
        try {
          // Thử gọi com.bloodlink.dao.NotificationDAO qua reflection
          Class<?> daoCls = Class.forName("com.bloodlink.dao.NotificationDAO");

          Object unreadObj = daoCls
              .getMethod("countUnread", long.class)
              .invoke(null, u.getId());
          int unread = (unreadObj instanceof Number) ? ((Number) unreadObj).intValue() : 0;

          Object listObj = daoCls
              .getMethod("findTopForHeader", long.class, int.class)
              .invoke(null, u.getId(), 5);

          // Gán vào request; JSTL có thể forEach trên List<?> bất kỳ
          req.setAttribute("unreadNotificationsCount", unread);
          if (listObj instanceof List<?>) {
            req.setAttribute("headerNotifications", listObj);
          }
        } catch (ClassNotFoundException e) {
          // Chưa có DAO -> giữ mặc định (không log lỗi để tránh làm bẩn log)
        } catch (Exception e) {
          // Có DAO nhưng lỗi runtime -> giữ mặc định, không chặn page
        }
      }
    }

    chain.doFilter(rq, rs);
  }
}
