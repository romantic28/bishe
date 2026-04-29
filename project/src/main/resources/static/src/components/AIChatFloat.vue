<template>
  <div class="ai-chat-float">
    <!-- 悬浮窗按钮 -->
    <div
      v-if="!isOpen"
      class="chat-button"
      @click="toggleChat"
      :title="'AI客服助手'"
    >
      <svg class="chat-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">
        <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
      </svg>
      <span v-if="unreadCount > 0" class="badge">{{ unreadCount }}</span>
    </div>

    <!-- 聊天窗口 -->
    <transition name="slide-up">
      <div v-if="isOpen" class="chat-window">
        <!-- 头部 -->
        <div class="chat-header">
          <h3>AI客服助手</h3>
          <button class="close-btn" @click="toggleChat">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor">
              <line x1="18" y1="6" x2="6" y2="18"></line>
              <line x1="6" y1="6" x2="18" y2="18"></line>
            </svg>
          </button>
        </div>

        <!-- 消息列表 -->
        <div class="chat-messages" ref="messagesContainer">
          <div
            v-for="(msg, index) in messages"
            :key="index"
            :class="['message', msg.role]"
          >
            <div class="message-content">
              {{ msg.content }}
            </div>
            <div class="message-time">{{ formatTime(msg.timestamp) }}</div>
          </div>

          <!-- 加载状态 -->
          <div v-if="isLoading" class="message assistant">
            <div class="message-content">
              <span class="typing-indicator">
                <span></span><span></span><span></span>
              </span>
            </div>
          </div>
        </div>

        <!-- 输入框 -->
        <div class="chat-input-area">
          <input
            v-model="inputMessage"
            type="text"
            placeholder="输入你的问题..."
            @keyup.enter="sendMessage"
            :disabled="isLoading"
            class="chat-input"
          />
          <button
            @click="sendMessage"
            :disabled="isLoading || !inputMessage.trim()"
            class="send-btn"
          >
            <svg viewBox="0 0 24 24" fill="currentColor">
              <path d="M16.6915026,12.4744748 L3.50612381,13.2599618 C3.19218622,13.2599618 3.03521743,13.4170592 3.03521743,13.5741566 L1.15159189,20.0151496 C0.8376543,20.8006365 0.99,21.89 1.77946707,22.52 C2.41,22.99 3.50612381,23.1 4.13399899,22.8429026 L21.714504,14.0454487 C22.6563168,13.5741566 23.1272231,12.6315722 22.9702544,11.6889879 L4.13399899,1.16151496 C3.34915502,0.9 2.40734225,0.9 1.77946707,1.4429026 C0.994623095,2.0766017 0.837654326,3.16593745 1.15159189,3.9514243 L3.03521743,10.3924173 C3.03521743,10.5495147 3.19218622,10.7066121 3.50612381,10.7066121 L16.6915026,11.4921 C16.6915026,11.4921 17.1624089,11.4921 17.1624089,12.0349026 C17.1624089,12.5777052 16.6915026,12.4744748 16.6915026,12.4744748 Z"></path>
            </svg>
          </button>
        </div>
      </div>
    </transition>
  </div>
</template>

<script setup>
import { ref, nextTick, onMounted, computed } from 'vue'
import { sendChatMessage, sendChatMessageStream } from '../api/aichat'
import { ElMessage } from 'element-plus'

const isOpen = ref(false)
const inputMessage = ref('')
const messages = ref([])
const isLoading = ref(false)
const messagesContainer = ref(null)
const sessionId = ref(null)
const unreadCount = ref(0)

// 切换聊天窗口
const toggleChat = () => {
  isOpen.value = !isOpen.value
  if (isOpen.value) {
    unreadCount.value = 0
    nextTick(() => {
      scrollToBottom()
    })
  }
}

// 滚动到底部
const scrollToBottom = () => {
  if (messagesContainer.value) {
    messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
  }
}

// 格式化时间
const formatTime = (timestamp) => {
  if (!timestamp) return ''
  const date = new Date(timestamp)
  const hours = String(date.getHours()).padStart(2, '0')
  const minutes = String(date.getMinutes()).padStart(2, '0')
  return `${hours}:${minutes}`
}

// 发送消息
const sendMessage = async () => {
  const message = inputMessage.value.trim()
  if (!message || isLoading.value) return

  // 添加用户消息
  messages.value.push({
    role: 'user',
    content: message,
    timestamp: new Date()
  })

  inputMessage.value = ''
  isLoading.value = true

  try {
    // 使用流式对话获取更好的用户体验
    let aiResponse = ''

    await sendChatMessageStream(
      message,
      sessionId.value,
      (chunk) => {
        aiResponse += chunk
        // 实时更新最后一条消息
        if (messages.value[messages.value.length - 1]?.role === 'assistant') {
          messages.value[messages.value.length - 1].content = aiResponse
        } else {
          messages.value.push({
            role: 'assistant',
            content: aiResponse,
            timestamp: new Date()
          })
        }
        nextTick(() => {
          scrollToBottom()
        })
      }
    ).then((newSessionId) => {
      if (newSessionId) {
        sessionId.value = newSessionId
      }
    })

    // 如果流式失败，尝试普通对话
    if (!aiResponse) {
      const response = await sendChatMessage(message, sessionId.value)
      if (response.result) {
        sessionId.value = response.result.sessionId
        messages.value.push({
          role: 'assistant',
          content: response.result.reply,
          timestamp: new Date()
        })
      }
    }
  } catch (error) {
    console.error('发送消息失败:', error)
    ElMessage.error('发送消息失败，请重试')
    // 移除最后一条用户消息
    messages.value.pop()
  } finally {
    isLoading.value = false
    nextTick(() => {
      scrollToBottom()
    })
  }
}

// 初始化
onMounted(() => {
  // 可以从localStorage恢复会话
  const savedSessionId = localStorage.getItem('ai_chat_session_id')
  if (savedSessionId) {
    sessionId.value = savedSessionId
  }
})

// 监听sessionId变化，保存到localStorage
const saveSessionId = () => {
  if (sessionId.value) {
    localStorage.setItem('ai_chat_session_id', sessionId.value)
  }
}

// 当sessionId改变时保存
watch(sessionId, saveSessionId)
</script>

<script>
import { watch } from 'vue'
</script>

<style scoped lang="scss">
.ai-chat-float {
  position: fixed;
  bottom: 20px;
  right: 20px;
  z-index: 999;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Microsoft YaHei', sans-serif;
}

// 悬浮按钮
.chat-button {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
  transition: all 0.3s ease;
  position: relative;

  &:hover {
    transform: scale(1.1);
    box-shadow: 0 6px 16px rgba(102, 126, 234, 0.6);
  }

  &:active {
    transform: scale(0.95);
  }

  .chat-icon {
    width: 28px;
    height: 28px;
    stroke-width: 2;
  }

  .badge {
    position: absolute;
    top: -5px;
    right: -5px;
    background: #ff4757;
    color: white;
    border-radius: 50%;
    width: 24px;
    height: 24px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 12px;
    font-weight: bold;
    border: 2px solid white;
  }
}

// 聊天窗口
.chat-window {
  position: absolute;
  bottom: 80px;
  right: 0;
  width: 380px;
  height: 600px;
  background: white;
  border-radius: 12px;
  box-shadow: 0 5px 40px rgba(0, 0, 0, 0.16);
  display: flex;
  flex-direction: column;
  overflow: hidden;

  @media (max-width: 480px) {
    width: calc(100vw - 20px);
    height: 70vh;
    bottom: 10px;
    right: 10px;
  }
}

// 头部
.chat-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 16px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-shrink: 0;

  h3 {
    margin: 0;
    font-size: 16px;
    font-weight: 600;
  }

  .close-btn {
    background: none;
    border: none;
    color: white;
    cursor: pointer;
    padding: 4px;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: opacity 0.2s;

    &:hover {
      opacity: 0.8;
    }

    svg {
      width: 20px;
      height: 20px;
      stroke-width: 2;
    }
  }
}

// 消息列表
.chat-messages {
  flex: 1;
  overflow-y: auto;
  padding: 16px;
  display: flex;
  flex-direction: column;
  gap: 12px;

  &::-webkit-scrollbar {
    width: 6px;
  }

  &::-webkit-scrollbar-track {
    background: transparent;
  }

  &::-webkit-scrollbar-thumb {
    background: #ddd;
    border-radius: 3px;

    &:hover {
      background: #bbb;
    }
  }
}

// 消息
.message {
  display: flex;
  flex-direction: column;
  gap: 4px;
  animation: slideIn 0.3s ease;

  &.user {
    align-items: flex-end;

    .message-content {
      background: #667eea;
      color: white;
      border-radius: 12px 12px 4px 12px;
    }
  }

  &.assistant {
    align-items: flex-start;

    .message-content {
      background: #f0f0f0;
      color: #333;
      border-radius: 12px 12px 12px 4px;
    }
  }

  .message-content {
    max-width: 85%;
    padding: 10px 14px;
    word-wrap: break-word;
    white-space: pre-wrap;
    line-height: 1.5;
    font-size: 14px;
  }

  .message-time {
    font-size: 12px;
    color: #999;
    padding: 0 4px;
  }
}

// 输入框区域
.chat-input-area {
  display: flex;
  gap: 8px;
  padding: 12px;
  background: #f9f9f9;
  border-top: 1px solid #eee;
  flex-shrink: 0;

  .chat-input {
    flex: 1;
    border: 1px solid #ddd;
    border-radius: 20px;
    padding: 8px 14px;
    font-size: 14px;
    outline: none;
    transition: border-color 0.2s;

    &:focus {
      border-color: #667eea;
    }

    &:disabled {
      background: #f0f0f0;
      cursor: not-allowed;
    }
  }

  .send-btn {
    width: 36px;
    height: 36px;
    border-radius: 50%;
    background: #667eea;
    color: white;
    border: none;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: all 0.2s;
    flex-shrink: 0;

    &:hover:not(:disabled) {
      background: #764ba2;
      transform: scale(1.05);
    }

    &:active:not(:disabled) {
      transform: scale(0.95);
    }

    &:disabled {
      opacity: 0.5;
      cursor: not-allowed;
    }

    svg {
      width: 18px;
      height: 18px;
    }
  }
}

// 加载动画
.typing-indicator {
  display: flex;
  gap: 4px;
  align-items: center;

  span {
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background: #999;
    animation: typing 1.4s infinite;

    &:nth-child(2) {
      animation-delay: 0.2s;
    }

    &:nth-child(3) {
      animation-delay: 0.4s;
    }
  }
}

// 动画
@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes typing {
  0%, 60%, 100% {
    opacity: 0.5;
    transform: translateY(0);
  }
  30% {
    opacity: 1;
    transform: translateY(-10px);
  }
}

.slide-up-enter-active,
.slide-up-leave-active {
  transition: all 0.3s ease;
}

.slide-up-enter-from {
  opacity: 0;
  transform: translateY(20px);
}

.slide-up-leave-to {
  opacity: 0;
  transform: translateY(20px);
}
</style>
