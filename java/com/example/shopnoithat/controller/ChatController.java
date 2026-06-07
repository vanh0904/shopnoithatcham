package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.Product;
import com.example.shopnoithat.entity.ChatMessage;
import com.example.shopnoithat.service.ProductService;
import com.example.shopnoithat.service.ChatMessageService;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.google.genai.Client;
import com.google.genai.types.GenerateContentConfig;
import com.google.genai.types.GenerateContentResponse;

import java.util.*;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/chatbot")
@CrossOrigin(origins = "*", allowedHeaders = "*")
public class ChatController {

    @Value("${gemini.api.key}")
    private String apiKey;

    @Autowired
    private ProductService productService;

    @Autowired
    private ChatMessageService chatMessageService;

    // Biến tạm lưu danh sách sản phẩm trong bộ nhớ để KHÔNG phải đọc lại Database liên tục
    private List<Product> cachedProducts = null;
    private long lastCacheTime = 0;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<Map<String, String>> chat(@RequestBody Map<String, String> body) {
        String userMessage = body.get("message");
        String sessionId = body.get("sessionId");
        
        if (sessionId == null || sessionId.trim().isEmpty() || sessionId.equals("undefined")) {
            sessionId = UUID.randomUUID().toString();
        }
        
        String senderName = body.getOrDefault("senderName", "Khách hàng ẩn danh");

        try {
            // 1. Lưu tin nhắn User (Chạy ngầm hoặc lưu nhanh)
            ChatMessage userChat = new ChatMessage();
            userChat.setSessionId(sessionId);
            userChat.setSenderType("USER");
            userChat.setSenderName(senderName);
            userChat.setContent(userMessage);
            userChat.setTimestamp(new Date());
            chatMessageService.save(userChat);

            // 2. TỐI ƯU TỐC ĐỘ: Cơ chế Cache dữ liệu sản phẩm trong 5 phút
            long currentTime = System.currentTimeMillis();
            if (cachedProducts == null || (currentTime - lastCacheTime > 5 * 60 * 1000)) {
                List<Product> allProducts = productService.findAll();
                if (allProducts != null) {
                    // Chỉ lấy tối đa 15 sản phẩm tiêu biểu để Prompt nhẹ hơn, AI xử lý nhanh hơn
                    cachedProducts = allProducts.stream().limit(15).collect(Collectors.toList());
                }
                lastCacheTime = currentTime;
            }

            StringBuilder productContext = new StringBuilder();
            productContext.append("Danh sách sản phẩm tiêu biểu tại CHẠM:\n");
            if (cachedProducts != null && !cachedProducts.isEmpty()) {
                for (Product p : cachedProducts) {
                    productContext.append(String.format("- %s - Giá: %,.0f đ\n", p.getName(), p.getPrice()));
                }
            }

            // 3. Gọi Gemini API bằng Client
            Client client = Client.builder().apiKey(apiKey).build();

            // TỐI ƯU PROMPT: Thêm yêu cầu "Trả lời ngắn gọn dưới 3 câu" giúp AI xử lý thần tốc
            String prompt = 
                    "Bạn là trợ lý AI cao cấp của showroom nội thất CHẠM.\n" + 
                    "Nhiệm vụ: Tư vấn lịch sự, trang nhã.\n" +
                    "YÊU CẦU TỐC ĐỘ: Trả lời thật ngắn gọn, cô đọng, đi thẳng vào vấn đề, không dài dòng (Dưới 3-4 câu ngắn).\n" +
                    "Chỉ tư vấn sản phẩm có tên sau đây:\n" +
                    productContext.toString() + "\n" +
                    "Khách hàng: " + userMessage + "\n" +
                    "Trợ lý CHẠM:";

            GenerateContentConfig config = GenerateContentConfig.builder().build();
            GenerateContentResponse response = client.models.generateContent(
                    "gemini-flash-latest",
                    prompt,
                    config
            );
            
            String reply = response.text();

            // 4. Lưu phản hồi Bot
            ChatMessage botChat = new ChatMessage();
            botChat.setSessionId(sessionId);
            botChat.setSenderType("ADMIN");
            botChat.setSenderName("CHẠM Assistant");
            botChat.setContent(reply);
            botChat.setTimestamp(new Date());
            chatMessageService.save(botChat);

            Map<String, String> responseData = new HashMap<>();
            responseData.put("reply", reply);
            responseData.put("sessionId", sessionId);

            return ResponseEntity.ok(responseData);

        } catch (Exception e) {
            e.printStackTrace();
            Map<String, String> errorData = new HashMap<>();
            errorData.put("reply", "Dạ, hệ thống đang bận một chút. Bạn cần hỏi về sản phẩm nào của CHẠM ạ?");
            errorData.put("sessionId", sessionId);
            return ResponseEntity.status(500).body(errorData);
        }
    }
}