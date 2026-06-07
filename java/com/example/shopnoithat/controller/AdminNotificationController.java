package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.Notification;
import com.example.shopnoithat.service.CategoryService;
import com.example.shopnoithat.service.NotificationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;


@Controller
@RequestMapping("/admin/notifications")
public class AdminNotificationController {

    @Autowired
    private NotificationService notificationService;
    @Autowired
    private CategoryService categoryService;

    @GetMapping
    public String index(Model model, @RequestParam(required = false) String keyword,
                        @RequestParam(defaultValue = "1") int page) {
        int pageNumber = Math.max(1, page) - 1;
        int pageSize = 7;
        org.springframework.data.domain.Page<com.example.shopnoithat.entity.Notification> result =
                notificationService.search(keyword, org.springframework.data.domain.PageRequest.of(pageNumber, pageSize));

        model.addAttribute("notifications", result.getContent());
        model.addAttribute("currentPage", pageNumber + 1);
        model.addAttribute("totalPages", result.getTotalPages() == 0 ? 1 : result.getTotalPages());
        model.addAttribute("keyword", keyword);
        model.addAttribute("categories", categoryService.findAll());
        return "admin/notifications";
    }

    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id) {
        Notification n = notificationService.markAsRead(id);
        if (n != null && n.getOrderId() != null) {
            return "redirect:/admin/orders/" + n.getOrderId();
        }
        return "redirect:/admin/notifications";
    }

    @GetMapping("/read/{id}")
    public String markRead(@PathVariable Long id) {
        notificationService.markAsRead(id);
        return "redirect:/admin/notifications";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        notificationService.delete(id);
        return "redirect:/admin/notifications";
    }
}
