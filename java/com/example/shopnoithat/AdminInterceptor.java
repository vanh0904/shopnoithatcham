package com.example.shopnoithat;

import com.example.shopnoithat.entity.User;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

@Component
public class AdminInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("/admin/login");
            return false;
        }

        // Chỉ đọc adminUser — KHÔNG fallback sang "user"
        // Admin phải đăng nhập đúng cổng /admin/login
        User adminUser = (User) session.getAttribute("adminUser");

        if (adminUser == null) {
            response.sendRedirect("/admin/login");
            return false;
        }

        // Kiểm tra role — chuẩn hóa chỉ dùng ROLE_ADMIN
        if (!"ROLE_ADMIN".equals(adminUser.getRole())) {
            session.removeAttribute("adminUser");
            response.sendRedirect("/admin/login");
            return false;
        }

        return true;
    }
}