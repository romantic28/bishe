package com.project.demo.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * AI客服聊天消息DTO
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AiChatMessage {
    
    /**
     * 用户消息内容
     */
    private String message;
    
    /**
     * 会话ID（用于多轮对话上下文）
     */
    private String sessionId;
    
    /**
     * 用户ID（可选，用于记录日志）
     */
    private Integer userId;
}
