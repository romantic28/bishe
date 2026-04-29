import request from '@/utils/request'

function buildMessageIdParams(message) {
  const id = typeof message === 'object'
    ? (message?.inform_id ?? message?.message_inform_id ?? message?.id)
    : message

  return {
    message_inform_id: id,
    inform_id: id,
  }
}

export function getMyMessageList(params) {
  return request.get('/api/message_inform/my_list', { params })
}

export function getMyUnreadCount() {
  return request.get('/api/message_inform/unread_count')
}

export function readMessage(message) {
  return request.post('/api/message_inform/read', null, {
    params: buildMessageIdParams(message),
  })
}

export function readAllMessages() {
  return request.post('/api/message_inform/read_all')
}

export function deleteMessage(message) {
  return request.get('/api/message_inform/del', {
    params: buildMessageIdParams(message),
  })
}

export function getMessageItemId(item) {
  return item?.inform_id ?? item?.message_inform_id ?? item?.id ?? ''
}
