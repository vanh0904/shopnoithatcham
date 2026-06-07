package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.ChatMessage;
import com.example.shopnoithat.service.ChatMessageService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/livechat")
public class LiveChatController {

    private static final Logger logger = LoggerFactory.getLogger(LiveChatController.class);

    @Autowired
    private ChatMessageService chatMessageService;

    private final String GEMINI_API_KEY = System.getenv("GEMINI_API_KEY");
    private final String GEMINI_API_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=" + GEMINI_API_KEY;

    @PostMapping("/send")
    public ResponseEntity<?> sendMessage(@RequestBody Map<String, String> payload, HttpSession session) {
        String content = payload.get("message");
        String sessionId = session.getId();
        
        com.example.shopnoithat.entity.User user = (com.example.shopnoithat.entity.User) session.getAttribute("user");
        String senderName = (user != null) ? user.getFullName() : "Khách hàng ẩn danh";

        if (content != null && !content.trim().isEmpty()) {
            // Save user message
            ChatMessage userMsg = new ChatMessage();
            userMsg.setSessionId(sessionId);
            userMsg.setSenderType("USER");
            userMsg.setSenderName(senderName);
            userMsg.setContent(content.trim());
            userMsg.setTimestamp(new Date());
            chatMessageService.save(userMsg);

            // Try to get AI reply
            if (GEMINI_API_KEY != null && !GEMINI_API_KEY.isEmpty()) {
                try {
                    RestTemplate restTemplate = new RestTemplate();
                    HttpHeaders headers = new HttpHeaders();
                    headers.setContentType(MediaType.APPLICATION_JSON);

                    String prompt = "Bạn là nhân viên tư vấn của cửa hàng nội thất Nhà Xinh. Hãy trả lời ngắn gọn, thân thiện và lịch sự. Câu hỏi của khách: " + content;

                    Map<String, Object> requestBody = new HashMap<>();
                    requestBody.put("contents", List.of(Map.of("parts", List.of(Map.of("text", prompt)))));

                    HttpEntity<Map<String, Object>> entity = new HttpEntity<>(requestBody, headers);
                    ResponseEntity<Map> response = restTemplate.postForEntity(GEMINI_API_URL, entity, Map.class);

                    if (response.getStatusCode().is2xxSuccessful() && response.getBody() != null) {
                        List<Map<String, Object>> candidates = (List<Map<String, Object>>) response.getBody().get("candidates");
                        if (candidates != null && !candidates.isEmpty()) {
                            Map<String, Object> contentObj = (Map<String, Object>) candidates.get(0).get("content");
                            if (contentObj != null) {
                                List<Map<String, Object>> parts = (List<Map<String, Object>>) contentObj.get("parts");
                                if (parts != null && !parts.isEmpty()) {
                                    String replyText = (String) parts.get(0).get("text");
                                    
                                    ChatMessage botMsg = new ChatMessage();
                                    botMsg.setSessionId(sessionId);
                                    botMsg.setSenderType("ADMIN"); // AI acts as admin initially
                                    botMsg.setContent(replyText);
                                    botMsg.setTimestamp(new Date());
                                    chatMessageService.save(botMsg);
                                }
                            }
                        }
                    }
                } catch (Exception e) {
                    logger.error("Error calling Gemini API", e);
                }
            }
        }
        return ResponseEntity.ok(Map.of("status", "ok"));
    }

    @GetMapping("/messages")
    public ResponseEntity<?> getMessages(HttpSession session) {
        List<ChatMessage> messages = chatMessageService.findBySessionIdOrderByTimestampAsc(session.getId());
        return ResponseEntity.ok(messages);
    }

    // Admin APIs
    @GetMapping("/admin/messages/{sessionId}")
    public ResponseEntity<?> getAdminMessages(@PathVariable String sessionId) {
        List<ChatMessage> messages = chatMessageService.findBySessionIdOrderByTimestampAsc(sessionId);
        return ResponseEntity.ok(messages);
    }

    @PostMapping("/admin/send/{sessionId}")
    public ResponseEntity<?> sendAdminMessage(@PathVariable String sessionId, @RequestBody Map<String, String> payload) {
        String content = payload.get("message");
        if (content != null && !content.trim().isEmpty()) {
            ChatMessage msg = new ChatMessage();
            msg.setSessionId(sessionId);
            msg.setSenderType("ADMIN");
            msg.setContent(content.trim());
            msg.setTimestamp(new Date());
            chatMessageService.save(msg);
        }
        return ResponseEntity.ok(Map.of("status", "ok"));
    }
}
