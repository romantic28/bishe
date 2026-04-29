import request from '@/utils/request'

// ========== 课程作业 /api/course_work ==========

export function getCourseWorkList(params) {
  return request.get('/api/course_work/get_list', { params })
}

export function getCourseWorkObj(params) {
  return request.get('/api/course_work/get_obj', { params })
}

export function addCourseWork(data) {
  return request.post('/api/course_work/add', data)
}

export function setCourseWork(id, data) {
  return request.post('/api/course_work/set', data, { params: { course_work_id: id } })
}

export function delCourseWork(params) {
  return request.get('/api/course_work/del', { params })
}

// ========== 学生作业 /api/student_homework ==========

export function getStudentHomeworkList(params) {
  return request.get('/api/student_homework/get_list', { params })
}

export function getStudentHomeworkObj(params) {
  return request.get('/api/student_homework/get_obj', { params })
}

export function submitStudentHomework(data) {
  return request.post('/api/student_homework/add', data)
}

export function setStudentHomework(id, data) {
  return request.post('/api/student_homework/set', data, { params: { student_homework_id: id } })
}

export function delStudentHomework(params) {
  return request.get('/api/student_homework/del', { params })
}
