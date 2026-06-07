package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class AuthService {

    @Autowired
    private UserService userService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    /**
     * Kết quả xác thực — trả về thay vì throw exception
     * để controller tự quyết định hiển thị lỗi gì.
     */
    public enum AuthResult {
        SUCCESS,
        USER_NOT_FOUND,
        WRONG_PASSWORD,
        ACCOUNT_LOCKED,
        NOT_ADMIN       // dùng cho trang admin: user tồn tại nhưng không phải ADMIN
    }

    /**
     * Xác thực chung — dùng cho cả /login và /admin/doLogin.
     * Tìm user theo email (nếu chứa @) hoặc username.
     * KHÔNG kiểm tra role ở đây — để controller tự kiểm tra theo từng trang.
     */
    public AuthResult authenticate(String identifier, String password) {
        User user = identifier.contains("@")
                ? userService.findByEmail(identifier)
                : userService.findByUsername(identifier);

        if (user == null) return AuthResult.USER_NOT_FOUND;
        if (!passwordEncoder.matches(password, user.getPassword())) return AuthResult.WRONG_PASSWORD;
        if (user.isLocked()) return AuthResult.ACCOUNT_LOCKED;

        return AuthResult.SUCCESS;
    }

    /**
     * Lấy User sau khi authenticate() trả SUCCESS.
     * Gọi hàm này để set vào session.
     */
    public User findUser(String identifier) {
        return identifier.contains("@")
                ? userService.findByEmail(identifier)
                : userService.findByUsername(identifier);
    }

    /**
     * Sinh câu hỏi CAPTCHA, lưu đáp án vào session.
     * Trả về chuỗi hiển thị: "3 + 7 = ?"
     */
    public String generateCaptcha(HttpSession session) {
        int a = (int) (Math.random() * 9) + 1;
        int b = (int) (Math.random() * 9) + 1;
        session.setAttribute("captchaAnswer", String.valueOf(a + b));
        return a + " + " + b + " = ?";
    }

    /**
     * Kiểm tra captcha người dùng nhập có đúng không.
     */
    public boolean verifyCaptcha(String input, HttpSession session) {
        String expected = (String) session.getAttribute("captchaAnswer");
        return input != null && expected != null && input.trim().equals(expected);
    }
}