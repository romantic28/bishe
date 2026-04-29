import request from '@/utils/request'

// ========== 课程分类 ==========
export function getCategoryList(params) {
  return request.get('/api/course_class_nameification/get_list', { params })
}

export function addCategory(data) {
  return request.post('/api/course_class_nameification/add', data)
}

export function setCategory(id, data) {
  return request.post('/api/course_class_nameification/set', data, {
    params: { course_class_nameification_id: id },
  })
}

export function delCategory(params) {
  return request.get('/api/course_class_nameification/del', { params })
}

// ========== 课程信息 ==========
export function getCourseList(params) {
  return request.get('/api/course_information/get_list', { params })
}

export function getCourseObj(params) {
  return request.get('/api/course_information/get_obj', { params })
}

export function addCourse(data) {
  return request.post('/api/course_information/add', data)
}

export function setCourse(id, data) {
  return request.post('/api/course_information/set', data, {
    params: { course_information_id: id },
  })
}

export function delCourse(params) {
  return request.get('/api/course_information/del', { params })
}

// 绕过后端 update_examine_state 接口的主键字段名 bug，直接用 set 接口更新审核状态
export function updateCourseExamineState(id, newState) {
  return request.post('/api/course_information/set', { examine_state: newState }, {
    params: { course_information_id: id },
  })
}

/**
 * 智能推荐课程（基于用户行为，协同过滤）
 */
export function getHitsCourseList(params) {
  return request.get('/api/course_information/get_hits_list', { params })
}

export function getCourseCount(params) {
  return request.get('/api/course_information/count', { params })
}

export function getCourseBarGroup(params) {
  return request.get('/api/course_information/bar_group', { params })
}

// ========== 选课信息 ==========
export function getCourseSelectionList(params) {
  return request.get('/api/course_selection_information/get_list', { params })
}

export function addCourseSelection(data) {
  return request.post('/api/course_selection_information/add', data)
}

export function setCourseSelection(id, data) {
  return request.post('/api/course_selection_information/set', data, {
    params: { course_selection_information_id: id },
  })
}

export function delCourseSelection(params) {
  return request.get('/api/course_selection_information/del', { params })
}

export function updateCourseSelectionExamineState(id, newState) {
  return request.get('/api/course_selection_information/update_examine_state', {
    params: { id, newState },
  })
}

// ========== 课程点击数 ==========
/**
 * 增加课程点击数
 * @param {number} courseId - 课程ID
 * @param {number} userId - 用户ID（可选）
 */
export function incrementCourseHits(courseId, userId = null) {
  const params = {}
  if (userId) {
    params.user_id = userId
  }
  return request.post(`/api/course_information/${courseId}/hits`, {}, { params })
}
