package com.project.demo.controller;

import com.project.demo.entity.AiChatMessage;
import com.project.demo.service.AiChatService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * AI客服控制器
 */
@RestController
@RequestMapping("/ai")
@Slf4j
public class AiChatController {

    @Autowired
    private AiChatService aiChatService;

    /**
     * 普通对话接口
     * POST /api/ai/chat
     * 
     * 请求体：
     * {
     *   "message": "这门课需要什么基础？",
     *   "sessionId": "xxx"  // 可选
     * }
     */
    @PostMapping("/chat")
    public Map<String, Object> chat(@RequestBody AiChatMessage chatMessage) {
        try {
            // 验证消息
            if (chatMessage == null || chatMessage.getMessage() == null || chatMessage.getMessage().isEmpty()) {
                return error(30001, "消息内容不能为空");
            }

            // 如果没有sessionId，生成一个新的
            if (chatMessage.getSessionId() == null || chatMessage.getSessionId().isEmpty()) {
                chatMessage.setSessionId(UUID.randomUUID().toString());
            }

            log.info("🤖 收到对话请求，sessionId: {}, 消息: {}", chatMessage.getSessionId(), chatMessage.getMessage());

            // 调用AI服务
            String reply = aiChatService.chat(chatMessage.getMessage(), chatMessage.getSessionId());

            // 构建响应
            Map<String, Object> data = new HashMap<>();
            data.put("reply", reply);
            data.put("sessionId", chatMessage.getSessionId());

            return success(data);

        } catch (Exception e) {
            log.error("❌ AI客服对话异常", e);
            return error(30001, "对话处理失败，请稍后重试");
        }
    }

    /**
     * 流式对话接口（SSE）
     * GET /api/ai/chat/stream?message=xxx&sessionId=xxx
     */
    @GetMapping("/chat/stream")
    public void chatStream(@RequestParam String message,
                          @RequestParam(required = false) String sessionId,
                          HttpServletResponse response) {
        try {
            // 验证消息
            if (message == null || message.isEmpty()) {
                response.getWriter().write("event: error\ndata: 消息内容不能为空\n\n");
                response.getWriter().flush();
                return;
            }

            // 生成sessionId
            if (sessionId == null || sessionId.isEmpty()) {
                sessionId = UUID.randomUUID().toString();
            }

            // 设置SSE响应头
            response.setContentType("text/event-stream");
            response.setCharacterEncoding("UTF-8");
            response.setHeader("Cache-Control", "no-cache");
            response.setHeader("Connection", "keep-alive");

            final String finalSessionId = sessionId;

            log.info("🤖 收到流式对话请求，sessionId: {}, 消息: {}", sessionId, message);

            // 流式调用
            aiChatService.chatStream(message, sessionId, new AiChatService.StreamCallback() {
                @Override
                public void onChunk(String chunk) {
                    try {
                        response.getWriter().write("data: " + chunk + "\n\n");
                        response.getWriter().flush();
                    } catch (IOException e) {
                        log.error("❌ 写入流数据失败", e);
                    }
                }

                @Override
                public void onError(Throwable throwable) {
                    try {
                        response.getWriter().write("event: error\n");
                        response.getWriter().write("data: " + throwable.getMessage() + "\n\n");
                        response.getWriter().flush();
                    } catch (IOException e) {
                        log.error("❌ 写入错误信息失败", e);
                    }
                }

                @Override
                public void onComplete() {
                    try {
                        response.getWriter().write("event: done\n");
                        response.getWriter().write("data: {\"sessionId\": \"" + finalSessionId + "\"}\n\n");
                        response.getWriter().flush();
                    } catch (IOException e) {
                        log.error("❌ 写入完成信息失败", e);
                    }
                }
            });

        } catch (Exception e) {
            log.error("❌ 流式对话异常", e);
            try {
                response.getWriter().write("event: error\ndata: 流式对话失败\n\n");
                response.getWriter().flush();
            } catch (IOException ex) {
                log.error("❌ 写入异常信息失败", ex);
            }
        }
    }

    /**
     * 清除会话
     * DELETE /api/ai/chat/session/{sessionId}
     */
    @DeleteMapping("/chat/session/{sessionId}")
    public Map<String, Object> clearSession(@PathVariable String sessionId) {
        try {
            aiChatService.clearSession(sessionId);
            return success("会话已清除");
        } catch (Exception e) {
            log.error("❌ 清除会话失败", e);
            return error(30002, "清除会话失败");
        }
    }

    /**
     * 成功响应
     */
    private Map<String, Object> success(Object data) {
        Map<String, Object> response = new HashMap<>();
        response.put("result", data);
        return response;
    }

    /**
     * 错误响应
     */
    private Map<String, Object> error(Integer code, String message) {
        Map<String, Object> response = new HashMap<>();
        Map<String, Object> error = new HashMap<>();
        error.put("code", code);
        error.put("message", message);
        response.put("error", error);
        return response;
    }
}
