import request from '@/utils/request'

// ========== 公告 ==========
export function getNoticeList(params) {
  return request.get('/api/notice/get_list', { params })
}

export function getNoticeObj(params) {
  return request.get('/api/notice/get_obj', { params })
}

export function addNotice(data) {
  return request.post('/api/notice/add', data)
}

export function setNotice(id, data) {
  return request.post('/api/notice/set', data, { params: { notice_id: id } })
}

export function delNotice(params) {
  return request.get('/api/notice/del', { params })
}

// ========== 通知发布 ==========
export function getReleasingNoticeList(params) {
  return request.get('/api/releasing_notices/get_list', { params })
}

export function addReleasingNotice(data) {
  return request.post('/api/releasing_notices/add', data)
}

export function setReleasingNotice(id, data) {
  return request.post('/api/releasing_notices/set', data, { params: { releasing_notices_id: id } })
}

export function delReleasingNotice(params) {
  return request.get('/api/releasing_notices/del', { params })
}

// ========== 消息通知记录 ==========
export function getMessageInformList(params) {
  return request.get('/api/message_inform/get_list', { params })
}

export function addMessageInform(data) {
  return request.post('/api/message_inform/add', data)
}

export function setMessageInform(id, data) {
  return request.post('/api/message_inform/set', data, { params: { message_inform_id: id } })
}

// ========== 轮播图 ==========
export function getSlidesList(params) {
  return request.get('/api/slides/get_list', { params })
}

export function addSlides(data) {
  return request.post('/api/slides/add', data)
}

export function setSlides(id, data) {
  return request.post('/api/slides/set', data, { params: { slides_id: id } })
}

export function delSlides(params) {
  return request.get('/api/slides/del', { params })
}

// ========== 文章 ==========
export function getArticleList(params) {
  return request.get('/api/article/get_list', { params })
}

export function getArticleObj(params) {
  return request.get('/api/article/get_obj', { params })
}

export function addArticle(data) {
  return request.post('/api/article/add', data)
}

export function setArticle(id, data) {
  return request.post('/api/article/set', data, { params: { article_id: id } })
}

export function delArticle(params) {
  return request.get('/api/article/del', { params })
}
