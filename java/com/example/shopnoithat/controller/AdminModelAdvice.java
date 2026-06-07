package com.example.shopnoithat.controller;

import com.example.shopnoithat.service.NotificationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

@ControllerAdvice(basePackages = "com.example.shopnoithat.controller")
public class AdminModelAdvice {

    @Autowired
    private NotificationService notificationService;

    @ModelAttribute("adminUnreadCount")
    public long adminUnreadCount() {
        try {
            return notificationService.countUnread();
        } catch (Exception e) {
            return 0L;
        }
    }
}
