package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.User;
import com.example.shopnoithat.service.AuthService;
import com.example.shopnoithat.service.AuthService.AuthResult;
import com.example.shopnoithat.service.CategoryService;
import com.example.shopnoithat.service.GmailService;
import com.example.shopnoithat.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.security.SecureRandom;

@Controller
public class AuthController {

    @Autowired private UserService userService;
    @Autowired private CategoryService categoryService;
    @Autowired private PasswordEncoder passwordEncoder;
    @Autowired private AuthService authService;
    @Autowired private GmailService gmailService;

    // ── LOGIN ─────────────────────────────────────────────────────────

    @GetMapping("/login")
    public String showLogin(Model model, HttpSession session) {

        // Nếu đã đăng nhập là ADMIN → chặn, đẩy về đúng cổng
        User adminUser = (User) session.getAttribute("adminUser");
        if (adminUser != null) return "redirect:/admin/dashboard";

        // Nếu đã đăng nhập là USER → về trang chủ
        User user = (User) session.getAttribute("user");
        if (user != null) return "redirect:/";

        model.addAttribute("categories", categoryService.findAll());
        addCaptchaIfNeeded(session, model);
        return "user/login";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam(required = false) String captcha,
            HttpSession session,
            Model model) {

        model.addAttribute("categories", categoryService.findAll());

        int failedAttempts = getFailedAttempts(session);

        // Kiểm tra CAPTCHA trước nếu đã sai >= 3 lần
        if (failedAttempts >= 3) {
            if (!authService.verifyCaptcha(captcha, session)) {
                failedAttempts++;
                session.setAttribute("failedAttempts", failedAttempts);
                model.addAttribute("error", "Captcha không đúng!");
                addCaptcha(session, model);
                return "user/login";
            }
        }

        AuthResult result = authService.authenticate(username, password);

        if (result != AuthResult.SUCCESS) {
            failedAttempts++;
            session.setAttribute("failedAttempts", failedAttempts);
            model.addAttribute("error", errorMessage(result));
            addCaptchaIfNeeded(session, model);
            return "user/login";
        }

        User user = authService.findUser(username);

        // Admin không được đăng nhập qua cổng user
        if ("ROLE_ADMIN".equals(user.getRole())) {
            return "redirect:/admin/login?adminOnly=true";
        }

        // Đăng nhập thành công
        session.setAttribute("user", user);
        session.setAttribute("failedAttempts", 0);
        session.removeAttribute("captchaAnswer");
        return "redirect:/";
    }

    // ── LOGOUT ────────────────────────────────────────────────────────

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    // ── REGISTER ─────────────────────────────────────────────────────

    @GetMapping("/register")
    public String showRegister(Model model) {
        model.addAttribute("categories", categoryService.findAll());
        return "user/register";
    }

    @PostMapping("/register")
    public String doRegister(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            @RequestParam String fullName,
            @RequestParam String email,
            Model model) {

        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("username", username);
        model.addAttribute("fullName", fullName);
        model.addAttribute("email", email);

        if (username == null || username.isBlank()) {
            model.addAttribute("error", "Tên đăng nhập không được để trống!");
            return "user/register";
        }
        if (email == null || email.isBlank()) {
            model.addAttribute("error", "Email không được để trống!");
            return "user/register";
        }
        if (password == null || password.length() < 6) {
            model.addAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự!");
            return "user/register";
        }
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Mật khẩu xác nhận không khớp!");
            return "user/register";
        }
        if (userService.findByUsername(username) != null) {
            model.addAttribute("error", "Tên đăng nhập đã tồn tại!");
            return "user/register";
        }
        if (userService.findByEmail(email) != null) {
            model.addAttribute("error", "Email đã được đăng ký!");
            return "user/register";
        }

        User user = userService.register(username, password, fullName, email);
        if (user == null) {
            model.addAttribute("error", "Tên đăng nhập hoặc email đã tồn tại!");
            return "user/register";
        }

        String subject = "Chào mừng bạn đến với CHẠM";
        String content = String.format("Xin chào %s,\n\nBạn đã đăng ký tài khoản thành công tại CHẠM.\nTên đăng nhập: %s\n\nChúc bạn có trải nghiệm mua sắm tuyệt vời!\n\nTrân trọng,\nCHẠM", user.getFullName(), user.getUsername());
        gmailService.sendMail(user.getEmail(), subject, content);

        return "redirect:/login?success=true";
    }

    // ── FORGOT PASSWORD ───────────────────────────────────────────────

    @GetMapping("/forgot-password")
    public String showForgotPassword(Model model) {
        model.addAttribute("categories", categoryService.findAll());
        return "user/forgot-password";
    }

    @PostMapping("/forgot-password")
    public String processForgotPassword(
            @RequestParam String username,
            @RequestParam String email,
            Model model) {

        model.addAttribute("categories", categoryService.findAll());
        User user = userService.findByUsername(username);
        if (user == null || user.getEmail() == null || !user.getEmail().equalsIgnoreCase(email)) {
            model.addAttribute("error", "Tên đăng nhập hoặc email không khớp với thông tin đã đăng ký.");
            return "user/forgot-password";
        }

        String temporaryPassword = generateRandomPassword(10);
        userService.changePassword(user, temporaryPassword);

        String subject = "Yêu cầu quên mật khẩu";
        String content = String.format("Xin chào %s,\n\nChúng tôi đã tạo mật khẩu tạm thời cho bạn.\nMật khẩu mới: %s\n\nSau khi đăng nhập, bạn nên đổi mật khẩu ngay để đảm bảo an toàn.\n\nTrân trọng,\nCHẠM", user.getFullName(), temporaryPassword);
        gmailService.sendMail(user.getEmail(), subject, content);

        model.addAttribute("success", "Mật khẩu tạm thời đã được gửi về email của bạn.");
        return "user/forgot-password";
    }

    // ── PROFILE ───────────────────────────────────────────────────────

    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        model.addAttribute("user", user);
        model.addAttribute("categories", categoryService.findAll());
        return "user/profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(
            @RequestParam String fullName,
            @RequestParam String email,
            @RequestParam(required = false) String phone,
            HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);
        userService.save(user);
        session.setAttribute("user", user);

        model.addAttribute("user", user);
        model.addAttribute("success", "Cập nhật thông tin thành công!");
        model.addAttribute("categories", categoryService.findAll());
        return "user/profile";
    }

    @PostMapping("/profile/change-password")
    public String changePassword(
            @RequestParam String currentPassword,
            @RequestParam String newPassword,
            @RequestParam String confirmPassword,
            HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        model.addAttribute("categories", categoryService.findAll());

        if (!passwordEncoder.matches(currentPassword, user.getPassword())) {
            model.addAttribute("pwError", "Mật khẩu hiện tại không đúng!");
            model.addAttribute("user", user);
            return "user/profile";
        }
        if (!newPassword.equals(confirmPassword)) {
            model.addAttribute("pwError", "Mật khẩu mới không khớp!");
            model.addAttribute("user", user);
            return "user/profile";
        }
        if (newPassword.length() < 6) {
            model.addAttribute("pwError", "Mật khẩu mới phải ít nhất 6 ký tự!");
            model.addAttribute("user", user);
            return "user/profile";
        }

        userService.changePassword(user, newPassword);
        session.setAttribute("user", userService.findByUsername(user.getUsername()));
        model.addAttribute("user", user);
        model.addAttribute("success", "Đổi mật khẩu thành công!");
        return "user/profile";
    }

    // ── HELPER ────────────────────────────────────────────────────────

    private int getFailedAttempts(HttpSession session) {
        Integer val = (Integer) session.getAttribute("failedAttempts");
        return val == null ? 0 : val;
    }

    /** Thêm CAPTCHA vào model nếu đã sai >= 3 lần */
    private void addCaptchaIfNeeded(HttpSession session, Model model) {
        if (getFailedAttempts(session) >= 3) {
            addCaptcha(session, model);
        }
    }

    private void addCaptcha(HttpSession session, Model model) {
        model.addAttribute("showCaptcha", true);
        model.addAttribute("captchaQuestion", authService.generateCaptcha(session));
    }

    private String errorMessage(AuthResult result) {
        return switch (result) {
            case ACCOUNT_LOCKED -> "Tài khoản của bạn đã bị khóa!";
            default -> "Tên đăng nhập hoặc mật khẩu không đúng!";
        };
    }

    private String generateRandomPassword(int length) {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        SecureRandom random = new SecureRandom();
        StringBuilder sb = new StringBuilder(length);
        for (int i = 0; i < length; i++) {
            sb.append(chars.charAt(random.nextInt(chars.length())));
        }
        return sb.toString();
    }
}