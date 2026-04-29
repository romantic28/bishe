import request from '@/utils/request'

// ========== 教学资源 ==========

/**
 * 上传资源文件（无需 token）
 */
export function uploadResourceFile(file) {
  const form = new FormData()
  form.append('file', file)
  return request.post('/api/teaching_resources/uploadResource', form, {
    headers: { 'Content-Type': 'multipart/form-data' },
  })
}

/**
 * 新增资源（保存为草稿）
 */
export function addResource(data) {
  return request.post('/api/teaching_resources/addResource', data)
}

/**
 * 获取资源详情
 */
export function getResourceObj(id) {
  return request.get('/api/teaching_resources/get_obj', { params: { teaching_resources_id: id } })
}

/**
 * 获取资源列表（通用，支持分页/筛选）
 */
export function getResourceList(params) {
  return request.get('/api/teaching_resources/get_list', { params })
}

/**
 * 获取已发布资源列表（学生端）
 */
export function getPublishedResourceList(params) {
  return request.get('/api/teaching_resources/get_published_list', { params })
}

/**
 * 按章节获取全部资源（教师端，含草稿）
 */
export function getResourceByChapter(chapterId) {
  return request.get('/api/teaching_resources/get_by_chapter', {
    params: { chapter_id: chapterId },
  })
}

/**
 * 修改资源
 */
export function setResource(id, data) {
  return request.post('/api/teaching_resources/set', data, {
    params: { teaching_resources_id: id },
  })
}

/**
 * 删除资源
 */
export function delResource(id) {
  return request.get('/api/teaching_resources/del', {
    params: { teaching_resources_id: id },
  })
}

/**
 * 发布资源（draft → published）
 */
export function publishResource(id) {
  return request.post('/api/teaching_resources/publish', null, {
    params: { teaching_resources_id: id },
  })
}

/**
 * 撤回发布（published → draft）
 */
export function unpublishResource(id) {
  return request.post('/api/teaching_resources/unpublish', null, {
    params: { teaching_resources_id: id },
  })
}

/**
 * 增加点击数（无需 token）
 */
export function addHits(id) {
  return request.post('/api/teaching_resources/add_hits', null, {
    params: { teaching_resources_id: id },
  })
}

// ========== 课程章节 ==========

/**
 * 获取章节列表
 */
export function getChapterList(courseId) {
  return request.get('/api/course_chapter/get_list', {
    params: { course_information_id: courseId, orderby: 'chapter_order asc', size: 100 },
  })
}

/**
 * 新增章节
 */
export function addChapter(data) {
  return request.post('/api/course_chapter/add', data)
}

/**
 * 修改章节
 */
export function setChapter(id, data) {
  return request.post('/api/course_chapter/set', data, {
    params: { chapter_id: id },
  })
}

/**
 * 删除章节
 */
export function delChapter(id) {
  return request.get('/api/course_chapter/del', {
    params: { chapter_id: id },
  })
}
