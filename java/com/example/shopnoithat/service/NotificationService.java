package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.Notification;
import com.example.shopnoithat.repository.NotificationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class NotificationService {

    @Autowired
    private NotificationRepository notificationRepository;

    public Notification create(String title, String content, String type, Long orderId, Long userId) {
        Notification n = new Notification();
        n.setTitle(title);
        n.setContent(content);
        n.setType(type);
        n.setOrderId(orderId);
        n.setUserId(userId);
        n.setCreatedAt(new java.util.Date());
        n.setIsRead(false);
        return notificationRepository.save(n);
    }

    public long countUnread() {
        return notificationRepository.countByIsReadFalse();
    }

    public long countUnreadForUser(Long userId) {
        return notificationRepository.countByIsReadFalseAndUserId(userId);
    }

    public List<Notification> listAll() {
        return notificationRepository.findAllByOrderByCreatedAtDesc();
    }

    public Page<Notification> listAll(Pageable pageable) {
        return notificationRepository.findAll(pageable);
    }

    public Page<Notification> search(String keyword, Pageable pageable) {
        if (keyword == null || keyword.isBlank()) return notificationRepository.findAll(pageable);
        return notificationRepository.findByTitleContainingIgnoreCaseOrContentContainingIgnoreCase(keyword, keyword, pageable);
    }

    public List<Notification> listForUser(Long userId) {
        return notificationRepository.findByUserIdOrderByCreatedAtDesc(userId);
    }

    public Optional<Notification> findById(Long id) { return notificationRepository.findById(id); }

    public Notification markAsRead(Long id) {
        Optional<Notification> op = notificationRepository.findById(id);
        if (op.isPresent()) {
            Notification n = op.get();
            n.setIsRead(true);
            return notificationRepository.save(n);
        }
        return null;
    }

    public void delete(Long id) { notificationRepository.deleteById(id); }
}
