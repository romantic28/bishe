import request from '../utils/request'

/**
 * 普通对话接口
 * @param {string} message - 用户消息
 * @param {string} sessionId - 会话ID（可选）
 */
export function sendChatMessage(message, sessionId = null) {
  return request.post('/api/ai/chat', {
    message,
    sessionId
  })
}

/**
 * 流式对话接口
 * @param {string} message - 用户消息
 * @param {string} sessionId - 会话ID（可选）
 * @param {Function} onChunk - 接收数据块的回调函数
 */
export async function sendChatMessageStream(message, sessionId = null, onChunk) {
  const params = new URLSearchParams()
  params.append('message', message)
  if (sessionId) {
    params.append('sessionId', sessionId)
  }

  const response = await fetch(`/api/ai/chat/stream?${params.toString()}`, {
    method: 'GET',
    headers: {
      'x-auth-token': localStorage.getItem('token') || ''
    }
  })

  if (!response.ok) {
    throw new Error(`HTTP error! status: ${response.status}`)
  }

  const reader = response.body.getReader()
  const decoder = new TextDecoder()
  let sessionIdResult = null

  try {
    while (true) {
      const { done, value } = await reader.read()
      if (done) break

      const chunk = decoder.decode(value, { stream: true })
      const lines = chunk.split('\n')

      for (const line of lines) {
        if (line.startsWith('data: ')) {
          const data = line.slice(6)
          if (data === '[DONE]') {
            continue
          }
          try {
            const parsed = JSON.parse(data)
            if (parsed.sessionId) {
              sessionIdResult = parsed.sessionId
            } else {
              onChunk(data)
            }
          } catch (e) {
            onChunk(data)
          }
        } else if (line.startsWith('event: done')) {
          // 流结束
        }
      }
    }
  } finally {
    reader.releaseLock()
  }

  return sessionIdResult
}

/**
 * 清除会话
 * @param {string} sessionId - 会话ID
 */
export function clearSession(sessionId) {
  return request.delete(`/api/ai/chat/session/${sessionId}`)
}
