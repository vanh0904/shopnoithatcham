package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.ChatMessage;
import com.example.shopnoithat.repository.ChatMessageRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ChatMessageService {
    @Autowired
    private ChatMessageRepository chatMessageRepository;

    public List<ChatMessage> findBySessionIdOrderByTimestampAsc(String sessionId) { return chatMessageRepository.findBySessionIdOrderByTimestampAsc(sessionId); }
    public List<String> findActiveSessions() { return chatMessageRepository.findActiveSessions(); }
    
    public java.util.Map<String, String> getSessionNames(List<String> sessionIds) {
        java.util.Map<String, String> sessionNames = new java.util.HashMap<>();
        for (String sessionId : sessionIds) {
            List<ChatMessage> messages = chatMessageRepository.findBySessionIdOrderByTimestampAsc(sessionId);
            String name = "Khách hàng ẩn danh";
            for (ChatMessage msg : messages) {
                if (msg.getSenderName() != null && !msg.getSenderName().isEmpty()) {
                    name = msg.getSenderName();
                    break;
                }
            }
            sessionNames.put(sessionId, name);
        }
        return sessionNames;
    }

    public ChatMessage save(ChatMessage message) { return chatMessageRepository.save(message); }
}
