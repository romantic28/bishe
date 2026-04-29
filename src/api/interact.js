import request from '@/utils/request'

// ========== 收藏 ==========
export function getCollectList(params) {
  return request.get('/api/collect/list', { params })
}

export function addCollect(data) {
  return request.post('/api/collect', data)
}

export function delCollect(params) {
  return request.delete(`/api/collect/${params.collect_id}`)
}

export function getCollectCount(params) {
  return request.get('/api/collect/count', { params })
}

// ========== 点赞 ==========
export function getPraiseList(params) {
  return request.get('/api/praise/get_list', { params })
}

export function addPraise(data) {
  return request.post('/api/praise/add', data)
}

export function delPraise(params) {
  return request.get('/api/praise/del', { params })
}

// ========== 评论 ==========
export function getCommentList(params) {
  return request.get('/api/comment/get_list', { params })
}

export function addComment(data) {
  return request.post('/api/comment/add', data)
}

export function setComment(id, data) {
  return request.post('/api/comment/set', data, { params: { comment_id: id } })
}

export function delComment(params) {
  return request.get('/api/comment/del', { params })
}

// ========== 点击量 ==========
export function addHit(data) {
  return request.post('/api/hits/add', data)
}
