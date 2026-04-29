import request from '@/utils/request'

/**
 * 新增用户（管理员）
 */
export function addUser(data) {
  return request.post('/user/add', data)
}

/**
 * 修改用户
 */
export function setUser(query, data) {
  return request.post('/user/set', data, { params: query })
}

/**
 * 删除用户
 */
export function delUser(params) {
  return request.get('/user/del', { params })
}

/**
 * 查询用户列表
 */
export function getUserList(params) {
  return request.get('/user/get_list', { params })
}

/**
 * 查询单个用户
 */
export function getUserObj(params) {
  return request.get('/user/get_obj', { params })
}

// ========== 用户组 ==========
export function getUserGroupList(params) {
  return request.get('/user_group/get_list', { params })
}

// ========== 学生用户 ==========
export function addStudentUser(data) {
  return request.post('/api/student_users/add', data)
}

export function setStudentUser(id, data) {
  return request.post('/api/student_users/set', data, { params: { student_users_id: id } })
}

export function getStudentUserById(userId) {
  return request.get('/api/student_users/get_user_by_id', { params: { userId, user_id: userId } })
}

export function getStudentList(params) {
  return request.get('/api/student_users/get_list', { params })
}

export function delStudentUser(params) {
  return request.get('/api/student_users/del', { params })
}

export function importStudents(file) {
  const form = new FormData()
  form.append('file', file)
  return request.post('/api/student_users/import_db', form)
}

export function exportStudents(params) {
  return request.get('/api/student_users/export_db', { params, responseType: 'blob' })
}

// ========== 教师用户 ==========
export function addTeacherUser(data) {
  return request.post('/api/teacher_user/add', data)
}

export function setTeacherUser(id, data) {
  return request.post('/api/teacher_user/set', data, { params: { teacher_user_id: id } })
}

export function getTeacherUserById(userId) {
  return request.get('/api/teacher_user/get_user_by_id', { params: { userId } })
}

export function getTeacherList(params) {
  return request.get('/api/teacher_user/get_list', { params })
}

export function updateTeacherExamineState(id, newState) {
  return request.get('/api/teacher_user/update_examine_state', { params: { id, newState } })
}

export function delTeacherUser(params) {
  return request.get('/api/teacher_user/del', { params })
}
