import request from '@/utils/request'

// ========== 错题记录 /api/user_answer_wrong ==========

function mapWrongParams(params = {}) {
  const p = { ...params }

  if ('user_id' in p) {
    if (!('student_id' in p) || p.student_id === null || p.student_id === undefined || p.student_id === '') {
      p.student_id = p.user_id
    }
    delete p.user_id
  }

  return p
}

function mapWrongPayload(data = {}) {
  const payload = { ...data }

  if ('user_id' in payload) {
    if (!('student_id' in payload) || payload.student_id === null || payload.student_id === undefined || payload.student_id === '') {
      payload.student_id = payload.user_id
    }
    delete payload.user_id
  }

  if ('question_name' in payload && !('title' in payload)) {
    payload.title = payload.question_name
    delete payload.question_name
  }

  if ('question_type' in payload && !('type' in payload)) {
    payload.type = payload.question_type
    delete payload.question_type
  }

  if ('question_answer' in payload && !('answer' in payload)) {
    payload.answer = payload.question_answer
    delete payload.question_answer
  }

  if ('user_answer' in payload && !('answers' in payload)) {
    payload.answers = payload.user_answer
    delete payload.user_answer
  }

  if ('question_score' in payload && !('score' in payload)) {
    payload.score = payload.question_score
    delete payload.question_score
  }

  if ('exam_question_id' in payload) {
    delete payload.exam_question_id
  }

  return payload
}

export function getWrongList(params) {
  return request.get('/api/user_answer_wrong/get_list', { params: mapWrongParams(params) })
}

export function getWrongObj(params) {
  return request.get('/api/user_answer_wrong/get_obj', { params: mapWrongParams(params) })
}

export function addWrong(data) {
  return request.post('/api/user_answer_wrong/add', mapWrongPayload(data))
}

export function setWrong(id, data) {
  return request.post('/api/user_answer_wrong/set', mapWrongPayload(data), { params: { user_answer_id: id } })
}

export function delWrong(params) {
  return request.get('/api/user_answer_wrong/del', { params: mapWrongParams(params) })
}

export function countWrong(params) {
  return request.get('/api/user_answer_wrong/count', { params: mapWrongParams(params) })
}

export function groupWrong(params) {
  return request.get('/api/user_answer_wrong/list_group', { params: mapWrongParams(params) })
}

export function barGroupWrong(params) {
  return request.get('/api/user_answer_wrong/bar_group', { params: mapWrongParams(params) })
}

export function exportWrong(params) {
  return request.get('/api/user_answer_wrong/export_db', {
    params: mapWrongParams(params),
    responseType: 'blob',
  })
}

// ========== 用户答题记录 /api/subject_user_answer ==========

export function getUserAnswerList(params) {
  return request.get('/api/subject_user_answer/get_list', { params })
}

export function getUserAnswerObj(params) {
  return request.get('/api/subject_user_answer/get_obj', { params })
}
