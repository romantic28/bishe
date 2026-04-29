package com.project.demo.service;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.google.gson.Gson;
import lombok.extern.slf4j.Slf4j;
import okhttp3.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.*;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;

/**
 * AI客服服务 - DeepSeek
 */
@Service
@Slf4j
public class AiChatService {

    @Value("${ai.deepseek.api-key}")
    private String apiKey;

    @Value("${ai.deepseek.api-url:https://api.deepseek.com/chat/completions}")
    private String apiUrl;

    @Value("${ai.deepseek.model:deepseek-chat}")
    private String model;

    @Value("${ai.deepseek.system-prompt:你是一个学生自主学习平台的智能客服助手，请用简洁友好的语言回答学生关于课程、作业、考试的问题。}")
    private String systemPrompt;

    private final OkHttpClient httpClient = new OkHttpClient.Builder()
            .connectTimeout(30, TimeUnit.SECONDS)
            .readTimeout(60, TimeUnit.SECONDS)
            .writeTimeout(30, TimeUnit.SECONDS)
            .build();
    private final Gson gson = new Gson();

    /**
     * 多轮对话上下文存储：sessionId -> 消息列表
     * 实际项目建议用Redis替代
     */
    private final Map<String, List<Map<String, String>>> sessionHistory = new ConcurrentHashMap<>();

    /**
     * 单次对话
     */
    public String chat(String userMessage, String sessionId) {
        try {
            // 检查API Key
            if (apiKey == null || apiKey.isEmpty() || apiKey.startsWith("sk-xxxxxxxx")) {
                log.error("❌ API Key未配置或为默认值");
                return "错误：API Key未配置，请在application.yml中配置DeepSeek API Key";
            }

            log.info("🤖 开始AI对话，sessionId: {}, 消息: {}", sessionId, userMessage);
            
            // 构建消息列表
            List<Map<String, String>> messages = buildMessages(userMessage, sessionId);

            // 构建请求体
            JSONObject requestBody = new JSONObject();
            requestBody.put("model", model);
            requestBody.put("messages", messages);
            requestBody.put("temperature", 0.6);
            requestBody.put("max_tokens", 1024);
            requestBody.put("stream", false);

            log.debug("📤 请求体: {}", requestBody.toJSONString());

            // 调用API
            String reply = callDeepSeekAPI(requestBody.toJSONString());

            // 保存到会话历史
            if (sessionId != null && !sessionId.isEmpty()) {
                saveToHistory(sessionId, userMessage, reply);
            }

            log.info("✅ AI客服回复成功，sessionId: {}", sessionId);
            return reply;

        } catch (Exception e) {
            log.error("❌ AI客服调用失败，错误信息: ", e);
            return "抱歉，我暂时无法回答您的问题，请稍后重试。";
        }
    }

    /**
     * 流式对话（返回流式响应）
     * 在客户端模拟流式效果
     */
    public void chatStream(String userMessage, String sessionId, StreamCallback callback) {
        try {
            if (apiKey == null || apiKey.isEmpty() || apiKey.startsWith("sk-xxxxxxxx")) {
                log.error("❌ API Key未配置");
                callback.onError(new Exception("API Key未配置"));
                return;
            }

            List<Map<String, String>> messages = buildMessages(userMessage, sessionId);

            JSONObject requestBody = new JSONObject();
            requestBody.put("model", model);
            requestBody.put("messages", messages);
            requestBody.put("temperature", 0.6);
            requestBody.put("max_tokens", 1024);
            requestBody.put("stream", false);

            log.info("🤖 开始流式对话，sessionId: {}", sessionId);

            // 调用普通API获取完整回复
            String fullReply = callDeepSeekAPI(requestBody.toJSONString());
            
            // 逐字符发送，模拟流式效果
            for (char c : fullReply.toCharArray()) {
                callback.onChunk(String.valueOf(c));
                try {
                    Thread.sleep(5);  // 5ms延迟，模拟流式
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    break;
                }
            }
            
            // 保存到历史
            if (sessionId != null && !sessionId.isEmpty()) {
                saveToHistory(sessionId, userMessage, fullReply);
            }
            
            callback.onComplete();

        } catch (Exception e) {
            log.error("❌ 流式对话失败", e);
            callback.onError(e);
        }
    }

    /**
     * 调用DeepSeek API
     */
    private String callDeepSeekAPI(String requestBody) throws IOException {
        log.info("📡 调用DeepSeek API，URL: {}", apiUrl);
        
        Request request = new Request.Builder()
                .url(apiUrl)
                .addHeader("Authorization", "Bearer " + apiKey)
                .addHeader("Content-Type", "application/json")
                .post(RequestBody.create(MediaType.parse("application/json"), requestBody))
                .build();

        try (Response response = httpClient.newCall(request).execute()) {
            String responseBody = response.body().string();
            
            log.debug("📥 API响应状态码: {}", response.code());
            log.debug("📥 API响应体: {}", responseBody);
            
            if (!response.isSuccessful()) {
                log.error("❌ API调用失败: {} {}", response.code(), response.message());
                log.error("❌ 响应体: {}", responseBody);
                throw new IOException("API调用失败: " + response.code() + " " + responseBody);
            }

            JSONObject jsonResponse = JSON.parseObject(responseBody);

            // 提取回复内容
            JSONArray choices = jsonResponse.getJSONArray("choices");
            if (choices != null && choices.size() > 0) {
                JSONObject choice = choices.getJSONObject(0);
                JSONObject message = choice.getJSONObject("message");
                String content = message.getString("content");
                log.info("✅ 成功提取回复内容");
                return content;
            }

            log.error("❌ 无法从API响应中提取内容");
            throw new IOException("无法从API响应中提取内容");

        }
    }

    /**
     * 构建消息列表（包含系统提示和历史上下文）
     */
    private List<Map<String, String>> buildMessages(String userMessage, String sessionId) {
        List<Map<String, String>> messages = new ArrayList<>();

        // 添加系统提示
        Map<String, String> systemMsg = new HashMap<>();
        systemMsg.put("role", "system");
        systemMsg.put("content", systemPrompt);
        messages.add(systemMsg);

        // 添加历史消息（最多保留10条）
        if (sessionId != null && !sessionId.isEmpty()) {
            List<Map<String, String>> history = sessionHistory.getOrDefault(sessionId, new ArrayList<>());
            int startIdx = Math.max(0, history.size() - 10);
            messages.addAll(history.subList(startIdx, history.size()));
        }

        // 添加当前用户消息
        Map<String, String> userMsg = new HashMap<>();
        userMsg.put("role", "user");
        userMsg.put("content", userMessage);
        messages.add(userMsg);

        return messages;
    }

    /**
     * 保存消息到会话历史
     */
    private void saveToHistory(String sessionId, String userMessage, String assistantReply) {
        List<Map<String, String>> history = sessionHistory.computeIfAbsent(sessionId, k -> new ArrayList<>());

        // 添加用户消息
        Map<String, String> userMsg = new HashMap<>();
        userMsg.put("role", "user");
        userMsg.put("content", userMessage);
        history.add(userMsg);

        // 添加助手回复
        Map<String, String> assistantMsg = new HashMap<>();
        assistantMsg.put("role", "assistant");
        assistantMsg.put("content", assistantReply);
        history.add(assistantMsg);

        // 防止内存溢出：超过20条消息时删除最早的
        if (history.size() > 20) {
            history.subList(0, 2).clear();
        }
    }

    /**
     * 清除会话历史
     */
    public void clearSession(String sessionId) {
        sessionHistory.remove(sessionId);
        log.info("会话已清除，sessionId: {}", sessionId);
    }

    /**
     * 流式回调接口
     */
    public interface StreamCallback {
        void onChunk(String chunk);
        void onError(Throwable throwable);
        void onComplete();
    }
}
