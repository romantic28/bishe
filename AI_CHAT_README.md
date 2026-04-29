# AI客服功能使用指南 - DeepSeek版本

## 概述
本项目集成了DeepSeek作为学生自主学习平台的智能客服助手。DeepSeek是一个高性能、低成本的AI模型，支持普通对话和流式对话两种模式。

---

## 快速开始

### 1. 获取DeepSeek API Key

访问 https://platform.deepseek.com/，按以下步骤操作：
1. 注册账号
2. 进入控制台
3. 创建API Key
4. 复制API Key

### 2. 配置API Key

编辑 `properties/localhost/project-spring_boot/application.yml`，替换你的DeepSeek API Key：

```yaml
ai:
  deepseek:
    api-key: sk-xxxxxxxx  # 替换为实际的API Key
    api-url: https://api.deepseek.com/chat/completions
    model: deepseek-chat
    system-prompt: "你是一个学生自主学习平台的智能客服助手..."
```

### 3. Maven依赖

已在 `pom.xml` 中添加必要的依赖：
- OkHttp 3.9.0（HTTP客户端，已有）
- Gson 2.8.9（JSON处理）
- FastJSON 1.2.75（JSON处理，已有）

### 4. 启动项目

```bash
cd project
mvn clean install
mvn spring-boot:run
```

---

## API接口文档

### 1. 普通对话接口

**请求**
```
POST /api/ai/chat
Content-Type: application/json

{
  "message": "这门课需要什么基础？",
  "sessionId": "session_xxx"  // 可选，用于多轮对话
}
```

**响应**
```json
{
  "result": {
    "reply": "这门课需要掌握Java基础、面向对象编程等...",
    "sessionId": "session_xxx"
  }
}
```

**示例（JavaScript）**
```javascript
const response = await fetch('/api/ai/chat', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
        message: '这门课需要什么基础？',
        sessionId: 'session_123'
    })
});
const data = await response.json();
console.log(data.result.reply);
```

---

### 2. 流式对话接口（SSE）

**请求**
```
GET /api/ai/chat/stream?message=xxx&sessionId=xxx
```

**响应**（Server-Sent Events）
```
data: 这
data: 门
data: 课
data: 需
data: 要
...
event: done
data: {"sessionId": "session_xxx"}
```

**示例（JavaScript）**
```javascript
const response = await fetch('/api/ai/chat/stream?message=请介绍Spring Cloud');
const reader = response.body.getReader();
const decoder = new TextDecoder();

while (true) {
    const { done, value } = await reader.read();
    if (done) break;
    
    const chunk = decoder.decode(value);
    console.log(chunk);  // 实时输出
}
```

---

### 3. 清除会话接口

**请求**
```
DELETE /api/ai/chat/session/{sessionId}
```

**响应**
```json
{
  "result": "会话已清除"
}
```

---

## 核心特性

### 多轮对话上下文
- 每个 `sessionId` 维护独立的对话历史
- 自动保留最近10条消息作为上下文
- 防止内存溢出：超过20条消息时自动清理

### 系统提示词
可在配置文件中自定义系统提示词，引导AI的回答风格：

```yaml
ai:
  deepseek:
    system-prompt: "你是一个学生自主学习平台的智能客服助手..."
```

### 错误处理
- API调用失败时返回友好的错误提示
- 所有异常都被捕获并记录到日志
- 支持自动重试机制

---

## 前端集成示例

### HTML + JavaScript

```html
<!DOCTYPE html>
<html>
<head>
    <title>AI客服</title>
    <script src="/static/ai-chat-client.js"></script>
</head>
<body>
    <div id="chat-box" style="border: 1px solid #ccc; height: 400px; overflow-y: auto; padding: 10px;"></div>
    <input type="text" id="message-input" placeholder="输入你的问题...">
    <button onclick="handleSendMessage()">发送</button>

    <script>
        let sessionId = null;

        async function handleSendMessage() {
            const message = document.getElementById('message-input').value;
            if (!message.trim()) return;

            // 显示用户消息
            document.getElementById('chat-box').innerHTML += '<p><strong>你:</strong> ' + message + '</p>';
            document.getElementById('message-input').value = '';

            // 调用AI
            const result = await sendChatMessage(message, sessionId);
            if (result) {
                sessionId = result.sessionId;
                document.getElementById('chat-box').innerHTML += '<p><strong>AI:</strong> ' + result.reply + '</p>';
            }
        }
    </script>
</body>
</html>
```

---

## 配置参数说明

| 参数 | 说明 | 默认值 |
|------|------|--------|
| `ai.deepseek.api-key` | DeepSeek API Key | 必填 |
| `ai.deepseek.api-url` | API地址 | https://api.deepseek.com/chat/completions |
| `ai.deepseek.model` | 使用的模型 | deepseek-chat |
| `ai.deepseek.system-prompt` | 系统提示词 | 见配置文件 |

---

## DeepSeek模型说明

### 可用模型

| 模型 | 说明 | 推荐场景 |
|------|------|---------|
| `deepseek-chat` | 通用对话模型 | 客服、问答 |
| `deepseek-coder` | 代码生成模型 | 编程相关问题 |

### 模型参数

- **temperature**: 0.6（控制回答的随机性，0-1之间）
- **max_tokens**: 1024（单次回复最大token数）
- **stream**: true/false（是否使用流式输出）

---

## 常见问题

### Q: 如何获取DeepSeek的API Key？
A: 访问 https://platform.deepseek.com/，注册账号后在控制台创建API Key。

### Q: DeepSeek的价格如何？
A: DeepSeek提供非常便宜的API价格，具体见官网定价页面。

### Q: 支持哪些模型？
A: 目前支持 `deepseek-chat` 和 `deepseek-coder`，可根据需要修改配置。

### Q: 如何实现多用户隔离？
A: 每个用户使用不同的 `sessionId`，系统会自动隔离对话历史。

### Q: 流式对话和普通对话有什么区别？
A: 
- **普通对话**：等待完整回复后一次性返回，适合简单问题
- **流式对话**：实时返回回复内容，适合长文本，用户体验更好

### Q: 如何限制API调用频率？
A: 可在 `AiChatController` 中添加拦截器实现频率限制。

---

## 日志查看

所有AI客服操作都会记录到日志，可通过以下方式查看：

```
# 查看INFO级别日志
tail -f logs/app.log | grep "AI客服"

# 查看ERROR级别日志
tail -f logs/app.log | grep "ERROR"
```

---

## 生产环境建议

1. **使用Redis替代内存存储**：将 `sessionHistory` 改为Redis，支持分布式部署
2. **添加请求限流**：防止API滥用
3. **敏感词过滤**：对用户输入进行敏感词检测
4. **审计日志**：记录所有对话内容用于审计
5. **超时控制**：设置合理的API调用超时时间
6. **错误监控**：集成错误监控系统（如Sentry）
7. **API Key管理**：使用环境变量或配置中心管理API Key

---

## 技术栈

- Spring Boot 2.2.5
- OkHttp 3.9.0（HTTP客户端）
- Gson 2.8.9（JSON处理）
- FastJSON 1.2.75（JSON处理）
- Java 8+
- MySQL（用于存储对话记录，可选）

---

## 支持

如有问题，请：
1. 查看日志：`logs/app.log`
2. 检查API Key是否正确
3. 确认网络连接
4. 查看本文档详细说明

---

## 更新日志

### v2.0 (DeepSeek版本)
- 改用DeepSeek API替代智谱AI
- 支持流式对话
- 优化了错误处理
- 改进了性能

### v1.0 (智谱AI版本)
- 初始版本，使用智谱AI SDK
