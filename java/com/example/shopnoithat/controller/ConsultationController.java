package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.Consultation;
import com.example.shopnoithat.entity.User;
import com.example.shopnoithat.service.ConsultationService;
import com.example.shopnoithat.service.GmailService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class ConsultationController {

    @Autowired
    private ConsultationService consultationService;

    @Autowired
    private GmailService gmailService;

    // Hiển thị giao diện trang tư vấn
    @GetMapping("/consultation")
    public String showConsultationPage(Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user != null && user.getEmail() != null) {
            model.addAttribute("userEmail", user.getEmail());
        }
        return "user/consultation"; // Hãy chắc chắn đường dẫn này khớp với thư mục chứa file JSP của bạn
    }

    // Xử lý khi khách hàng bấm gửi form đăng ký tư vấn
    @PostMapping("/consultation")
    public String handleRegisterConsultation(
            @RequestParam("name") String name,
            @RequestParam("phone") String phone,
            @RequestParam("type") String type,
            @RequestParam("message") String message,
            @RequestParam(value = "email", required = false) String email,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        // Khởi tạo thực thể và gán giá trị từ form
        Consultation consultation = new Consultation();
        consultation.setName(name);
        consultation.setPhone(phone);
        consultation.setType(type);
        consultation.setMessage(message);
        // Thuộc tính status và createdAt đã tự động sinh ở @PrePersist trong Entity của bạn

        // Lưu vào cơ sở dữ liệu cho Admin quản lý
        consultationService.save(consultation);

        String recipientEmail = null;
        User user = (User) session.getAttribute("user");
        if (email != null && !email.isBlank()) {
            recipientEmail = email;
        } else if (user != null && user.getEmail() != null && !user.getEmail().isBlank()) {
            recipientEmail = user.getEmail();
        }

        if (recipientEmail != null && !recipientEmail.isBlank()) {
            String subject = "Xác nhận đăng ký tư vấn thiết kế";
            String content = String.format("Xin chào %s,\n\nChúng tôi đã nhận được yêu cầu tư vấn của bạn.\n\nSố điện thoại: %s\nLoại hình: %s\nNội dung: %s\n\nChuyên viên thiết kế sẽ liên hệ lại bạn sớm nhất.\n\nTrân trọng,\nCHẠM",
                    name, phone, type, message);
            gmailService.sendMail(recipientEmail, subject, content);
        }

        // Gửi một Flag thông báo thành công qua trang JSP sau khi redirect
        redirectAttributes.addFlashAttribute("submitSuccess", true);

        return "redirect:/consultation";
    }
}