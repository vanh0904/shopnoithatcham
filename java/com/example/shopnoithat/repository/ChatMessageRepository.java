package com.example.shopnoithat.repository;

import com.example.shopnoithat.entity.ChatMessage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ChatMessageRepository extends JpaRepository<ChatMessage, Long> {
    List<ChatMessage> findBySessionIdOrderByTimestampAsc(String sessionId);
    
    @Query("SELECT c.sessionId FROM ChatMessage c GROUP BY c.sessionId ORDER BY MAX(c.timestamp) DESC")
    List<String> findActiveSessions();
}
