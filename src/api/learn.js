import request from '@/utils/request'

// ========== 授课记录 ==========
export function getLectureRecordList(params) {
  return request.get('/api/lecture_record/get_list', { params })
}

export function getLectureRecordObj(params) {
  return request.get('/api/lecture_record/get_obj', { params })
}

export function addLectureRecord(data) {
  return request.post('/api/lecture_record/add', data)
}

export function setLectureRecord(id, data) {
  return request.post('/api/lecture_record/set', data, { params: { lecture_record_id: id } })
}

export function delLectureRecord(params) {
  return request.get('/api/lecture_record/del', { params })
}

// ========== 教学资源 ==========
export function getTeachingResourceList(params) {
  return request.get('/api/teaching_resources/get_list', { params })
}

export function getTeachingResourceObj(params) {
  return request.get('/api/teaching_resources/get_obj', { params })
}

export function addTeachingResource(data) {
  return request.post('/api/teaching_resources/add', data)
}

export function setTeachingResource(id, data) {
  return request.post('/api/teaching_resources/set', data, { params: { teaching_resources_id: id } })
}

export function delTeachingResource(params) {
  return request.get('/api/teaching_resources/del', { params })
}

// ========== 学习行为 ==========
export function getLearningBehaviorList(params) {
  return request.get('/api/learning_behavior/get_list', { params })
}

export function addLearningBehavior(data) {
  return request.post('/api/learning_behavior/add', data)
}

export function setLearningBehavior(id, data) {
  return request.post('/api/learning_behavior/set', data, { params: { learning_behavior_id: id } })
}

// ========== 学习进度 ==========
export function getProgressList(params) {
  return request.get('/api/progress/get_list', { params })
}

export function addProgress(data) {
  return request.post('/api/progress/add', data)
}

export function setProgress(id, data) {
  return request.post('/api/progress/set', data, { params: { progress_id: id } })
}

// ========== 学生评价 ==========
export function getStudentEvaluationList(params) {
  return request.get('/api/student_evaluation/get_list', { params })
}

export function addStudentEvaluation(data) {
  return request.post('/api/student_evaluation/add', data)
}

export function setStudentEvaluation(id, data) {
  return request.post('/api/student_evaluation/set', data, { params: { student_evaluation_id: id } })
}
