import request from '@/utils/request'

// ========== 题库管理 /api/exam_question_database ==========

export async function getQuestionList(params) {
  const p = { ...params }

  // 后端题型字段统一使用 type
  if (p.question_type !== undefined && p.question_type !== null && p.question_type !== '') {
    const typeMap = {
      '1': '单选题',
      '2': '多选题',
      '3': '判断题',
      '4': '简答题',
      '5': '填空题',
    }
    p.type = typeMap[String(p.question_type)] ?? p.question_type
    delete p.question_type
  }

  if (p.type !== undefined && p.type !== null && p.type !== '') {
    const typeMap = {
      '1': '单选题',
      '2': '多选题',
      '3': '判断题',
      '4': '简答题',
      '5': '填空题',
    }
    p.type = typeMap[String(p.type)] ?? p.type
  }

  const res = await request.get('/api/exam_question_database/get_list', { params: p })
  return {
    ...res,
    data: extractList(res).map(normalizeExamQuestion),
    total: extractTotal(res),
  }
}

export function getQuestionObj(params) {
  return request.get('/api/exam_question_database/get_obj', { params })
}

function mapQuestionPayload(data) {
  const payload = { ...data }

  if ('question_type' in payload) {
    payload.type = payload.question_type
    delete payload.question_type
  }

  if ('question_answer' in payload) {
    payload.answer = payload.question_answer
    delete payload.question_answer
  }

  if ('question_title' in payload) {
    payload.title = payload.question_title
    delete payload.question_title
  }

  if ('question_score' in payload) {
    payload.score = payload.question_score
    delete payload.question_score
  }

  if ('question_analysis' in payload) {
    payload.question_analysis = payload.question_analysis
  }

  if ('analysis' in payload && !('question_analysis' in payload)) {
    payload.question_analysis = payload.analysis
    delete payload.analysis
  }

  if ('question_item' in payload) {
    payload.question_item = payload.question_item
  }

  return payload
}

export function addQuestion(data) {
  return request.post('/api/exam_question_database/add', mapQuestionPayload(data))
}

export function setQuestion(id, data) {
  return request.post('/api/exam_question_database/set', mapQuestionPayload(data), { params: { exam_question_id: id } })
}

export function delQuestion(params) {
  const p = { ...params }

  // 单条删除统一传 exam_question_id
  if ('exam_question_database_id' in p && !('exam_question_id' in p)) {
    p.exam_question_id = p.exam_question_database_id
    delete p.exam_question_database_id
  }

  // 批量删除：只在明确给出主键集合时传 ids
  if (Array.isArray(p.exam_question_ids)) {
    p.exam_question_ids = p.exam_question_ids.filter(Boolean)
  }

  return request.get('/api/exam_question_database/del', { params: p })
}

// ========== 试卷管理 /api/subject_exam ==========

function extractList(res) {
  if (Array.isArray(res?.data)) return res.data
  if (Array.isArray(res?.result?.list)) return res.result.list
  return []
}

function extractObj(res) {
  if (res?.data && !Array.isArray(res.data)) return res.data
  if (res?.result?.obj) return res.result.obj
  if (Array.isArray(res?.result?.list) && res.result.list.length) return res.result.list[0]
  return null
}

function extractTotal(res) {
  if (typeof res?.total === 'number') return res.total
  if (typeof res?.result?.count === 'number') return res.result.count
  return 0
}

function normalizeStatusValue(status) {
  if (typeof status === 'number') return status
  if (typeof status === 'boolean') return status ? 1 : 0
  if (typeof status === 'string') {
    if (status === '启用') return 1
    if (status === '禁用') return 0
  }
  return status ?? 0
}

function normalizeReuseValue(reuse) {
  if (typeof reuse === 'number') return reuse
  if (typeof reuse === 'boolean') return reuse ? 1 : 0
  if (typeof reuse === 'string') {
    if (reuse === '启用') return 1
    if (reuse === '禁用') return 0
  }
  return reuse ?? 0
}

function normalizeExam(row) {
  if (!row) return row

  const subjectExamId = row.subject_exam_id ?? row.exam_id ?? row.id
  const examName = row.exam_name ?? row.name ?? ''
  const examDuration = row.exam_duration ?? row.duration ?? 0
  const examTotalScore = row.exam_total_score ?? row.score ?? 0
  const examState = normalizeStatusValue(row.exam_state ?? row.status)
  const reuseState = normalizeReuseValue(row.reuse_state)
  const subjectId = row.subject_id ?? row.subject ?? null
  const subjectName = row.subject_name ?? row.subjectName ?? row.subject_title ?? ''
  const courseInformationId = row.course_information_id ?? row.course_id ?? row.source_id ?? null
  const courseName = row.course_name ?? row.courseName ?? ''

  return {
    ...row,
    id: subjectExamId,
    exam_id: subjectExamId,
    subject_exam_id: subjectExamId,
    name: examName,
    exam_name: examName,
    duration: examDuration,
    exam_duration: examDuration,
    score: examTotalScore,
    exam_total_score: examTotalScore,
    status: examState === 1 ? '启用' : '禁用',
    exam_state: examState,
    reuse_state: reuseState,
    subject_id: subjectId,
    subject_name: subjectName,
    course_information_id: courseInformationId,
    course_id: courseInformationId,
    course_name: courseName,
    open_start: row.open_start ?? null,
    open_end: row.open_end ?? null,
    exam_desc: row.exam_desc ?? row.description ?? '',
  }
}

export async function getExamList(params) {
  const p = { ...params }
  if (p.exam_state !== undefined && p.exam_state !== null && p.exam_state !== '') {
    p.status = Number(p.exam_state) === 1 ? '启用' : '禁用'
  }
  delete p.exam_state
  const res = await request.get('/api/subject_exam/get_list', { params: p })
  const list = extractList(res).map(normalizeExam)
  return {
    ...res,
    data: list,
    total: extractTotal(res),
  }
}

export async function getExamObj(params) {
  // 后端参数名为 exam_id
  const p = { ...params }
  if ('subject_exam_id' in p) {
    p.exam_id = p.subject_exam_id
    delete p.subject_exam_id
  }
  const res = await request.get('/api/subject_exam/get_obj', { params: p })
  return {
    ...res,
    data: normalizeExam(extractObj(res)),
  }
}

function toMysqlDatetime(val) {
  if (!val) return val
  const d = val instanceof Date ? val : new Date(val)
  if (Number.isNaN(d.getTime())) return val
  const pad = (n) => String(n).padStart(2, '0')
  return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())} ${pad(d.getHours())}:${pad(d.getMinutes())}:${pad(d.getSeconds())}`
}

function mapExamPayload(data) {
  const payload = { ...data }

  if ('subject_exam_id' in payload && !('exam_id' in payload)) {
    payload.exam_id = payload.subject_exam_id
    delete payload.subject_exam_id
  }

  if ('exam_name' in payload) {
    payload.name = payload.exam_name
    delete payload.exam_name
  }

  if ('exam_duration' in payload) {
    payload.duration = payload.exam_duration
    delete payload.exam_duration
  }

  if ('exam_total_score' in payload) {
    payload.score = payload.exam_total_score
    delete payload.exam_total_score
  }

  if ('exam_state' in payload) {
    payload.status = Number(payload.exam_state) === 1 ? '启用' : '禁用'
    delete payload.exam_state
  }

  if ('reuse_state' in payload) {
    payload.reuse_state = Number(payload.reuse_state) === 1 ? '启用' : '禁用'
  }

  if ('course_id' in payload && !('course_information_id' in payload)) {
    payload.course_information_id = payload.course_id
    delete payload.course_id
  }

  if ('subject' in payload && !('subject_id' in payload)) {
    payload.subject_id = payload.subject
    delete payload.subject
  }

  if ('subject_title' in payload && !('subject_name' in payload)) {
    payload.subject_name = payload.subject_title
    delete payload.subject_title
  }

  if ('courseName' in payload && !('course_name' in payload)) {
    payload.course_name = payload.courseName
    delete payload.courseName
  }

  if ('subjectName' in payload && !('subject_name' in payload)) {
    payload.subject_name = payload.subjectName
    delete payload.subjectName
  }

  if ('open_start' in payload) {
    payload.open_start = toMysqlDatetime(payload.open_start)
  }

  if ('open_end' in payload) {
    payload.open_end = toMysqlDatetime(payload.open_end)
  }

  if ('exam_desc' in payload) {
    payload.exam_desc = payload.exam_desc
  }

  return payload
}

export function addExam(data) {
  return request.post('/api/subject_exam/add', mapExamPayload(data))
}

export function setExam(id, data) {
  return request.post('/api/subject_exam/set', mapExamPayload(data), { params: { exam_id: id } })
}

export function publishExam(examId) {
  return request.post('/api/subject_exam/publish', null, { params: { exam_id: examId } })
}

export function delExam(params) {
  const p = { ...params }
  if ('subject_exam_id' in p && !('exam_id' in p)) {
    p.exam_id = p.subject_exam_id
    delete p.subject_exam_id
  }
  return request.get('/api/subject_exam/del', { params: p })
}

// ========== 试卷题目 /api/subject_exam_question ==========

function normalizeExamQuestion(row) {
  if (!row) return row

  const questionTypeNameMap = {
    '1': '单选题',
    '2': '多选题',
    '3': '判断题',
    '4': '简答题',
    '5': '填空题',
  }

  // 兼容不同的题型字段名
  let qType = row.question_type ?? row.type
  
  // 如果后端直接返回了 "单选题" 等中文字符串，尝试转回数字 ID
  const typeReverseMap = {
    '单选题': '1',
    '多选题': '2',
    '判断题': '3',
    '简答题': '4',
    '主观题': '4',
    '填空题': '5', 
  }
  if (typeReverseMap[qType]) {
    qType = typeReverseMap[qType]
  }

  const normalizedType = String(qType ?? '')
  const normalizedTypeName = questionTypeNameMap[normalizedType] || row.type || row.question_type || '未知'

  return {
    ...row,
    exam_question_database_id: row.exam_question_database_id ?? row.exam_question_id ?? row.id,
    subject_exam_question_id: row.subject_exam_question_id ?? row.exam_question_id ?? row.id,
    exam_question_id: row.exam_question_id ?? row.id ?? row.exam_question_database_id,
    exam_id: row.exam_id ?? row.subject_exam_id ?? null,
    subject_id: row.subject_id ?? row.subject ?? null,
    subject_name: row.subject_name ?? row.subjectName ?? '',
    question_order: row.question_order ?? row.question_sort ?? row.sort ?? 0,
    question_score: row.question_score ?? row.score,
    question_title: row.question_title ?? row.title,
    question_answer: row.question_answer ?? row.answer,
    question_analysis: row.question_analysis ?? row.answer_analysis ?? row.analysis,
    answer_analysis: row.answer_analysis ?? row.question_analysis ?? row.analysis,
    question_type: normalizedType,
    question_item: row.question_item ?? row.item,
    type: normalizedTypeName,
    title: row.title ?? row.question_title,
    score: row.score ?? row.question_score,
    answer: row.answer ?? row.question_answer,
    analysis: row.analysis ?? row.answer_analysis ?? row.question_analysis,
  }
}

export async function getExamQuestionList(params) {
  const p = { ...params }
  if ('subject_exam_id' in p && !('exam_id' in p)) {
    p.exam_id = p.subject_exam_id
    delete p.subject_exam_id
  }
  const res = await request.get('/api/subject_exam_question/get_list', { params: p })
  return {
    ...res,
    data: extractList(res).map(normalizeExamQuestion),
    total: extractTotal(res),
  }
}

export function addExamQuestion(data) {
  const payload = { ...data }
  if ('subject_exam_id' in payload && !('exam_id' in payload)) {
    payload.exam_id = payload.subject_exam_id
    delete payload.subject_exam_id
  }
  if ('subject_exam_question_id' in payload) {
    delete payload.subject_exam_question_id
  }
  if ('exam_question_id' in payload) {
    delete payload.exam_question_id
  }
  if ('question_analysis' in payload) {
    payload.answer_analysis = payload.question_analysis
    delete payload.question_analysis
  }
  if ('analysis' in payload && !('answer_analysis' in payload)) {
    payload.answer_analysis = payload.analysis
    delete payload.analysis
  }
  if ('question_type' in payload && !('type' in payload)) {
    payload.type = payload.question_type
    delete payload.question_type
  }
  if ('question_title' in payload && !('title' in payload)) {
    payload.title = payload.question_title
    delete payload.question_title
  }
  if ('question_score' in payload && !('score' in payload)) {
    payload.score = payload.question_score
    delete payload.question_score
  }
  if ('question_answer' in payload && !('answer' in payload)) {
    payload.answer = payload.question_answer
    delete payload.question_answer
  }
  if ('item' in payload && !('question_item' in payload)) {
    payload.question_item = payload.item
    delete payload.item
  }
  return request.post('/api/subject_exam_question/add', payload)
}

export function setExamQuestion(id, data) {
  const payload = { ...data }
  if ('subject_exam_id' in payload && !('exam_id' in payload)) {
    payload.exam_id = payload.subject_exam_id
    delete payload.subject_exam_id
  }
  if ('question_analysis' in payload) {
    payload.answer_analysis = payload.question_analysis
    delete payload.question_analysis
  }
  if ('analysis' in payload && !('answer_analysis' in payload)) {
    payload.answer_analysis = payload.analysis
    delete payload.analysis
  }
  if ('question_type' in payload && !('type' in payload)) {
    payload.type = payload.question_type
    delete payload.question_type
  }
  if ('question_title' in payload && !('title' in payload)) {
    payload.title = payload.question_title
    delete payload.question_title
  }
  if ('question_score' in payload && !('score' in payload)) {
    payload.score = payload.question_score
    delete payload.question_score
  }
  if ('question_answer' in payload && !('answer' in payload)) {
    payload.answer = payload.question_answer
    delete payload.question_answer
  }
  if ('item' in payload && !('question_item' in payload)) {
    payload.question_item = payload.item
    delete payload.item
  }
  if ('subject_exam_question_id' in payload) {
    delete payload.subject_exam_question_id
  }
  return request.post('/api/subject_exam_question/set', payload, { params: { exam_question_id: id } })
}

export function delExamQuestion(params) {
  const p = { ...params }
  if ('id' in p && !('exam_question_id' in p)) {
    p.exam_question_id = p.id
    delete p.id
  }
  if ('subject_exam_question_id' in p && !('exam_question_id' in p)) {
    p.exam_question_id = p.subject_exam_question_id
  }
  delete p.subject_exam_question_id
  return request.get('/api/subject_exam_question/del', { params: p })
}

// ========== 答卷管理 /api/subject_user_answer ==========

function normalizeAnswer(row) {
  if (!row) return row

  let userAnswerList = row.user_answer_list

  if (!Array.isArray(userAnswerList) && row.score_detail) {
    try {
      userAnswerList = typeof row.score_detail === 'string' ? JSON.parse(row.score_detail) : row.score_detail
    } catch {
      userAnswerList = []
    }
  }

  if (!Array.isArray(userAnswerList)) {
    userAnswerList = []
  }

  return {
    ...row,
    subject_user_answer_id: row.subject_user_answer_id ?? row.user_answer_id ?? row.id,
    user_name: row.user_name ?? row.nickname,
    subject_exam_id: row.subject_exam_id ?? row.exam_id,
    objective_score: row.objective_score ?? 0,
    subjective_score: row.subjective_score ?? 0,
    score: row.score ?? 0,
    score_state: Number(row.score_state ?? 0),
    create_time: formatAnswerTime(row.create_time),
    user_answer_list: userAnswerList,
  }
}

function formatAnswerTime(val) {
  if (!val && val !== 0) return ''

  const timestamp = Number(val)
  const date = Number.isNaN(timestamp) ? new Date(val) : new Date(String(timestamp).length === 10 ? timestamp * 1000 : timestamp)
  if (Number.isNaN(date.getTime())) return String(val)

  const pad = (n) => String(n).padStart(2, '0')
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}:${pad(date.getSeconds())}`
}

function mapAnswerQueryParams(params) {
  const p = { ...params }

  if ('subject_exam_id' in p && !('exam_id' in p)) {
    p.exam_id = p.subject_exam_id
    delete p.subject_exam_id
  }

  if ('limit' in p && !('size' in p)) {
    p.size = p.limit
    delete p.limit
  }

  return p
}

export async function getAnswerList(params) {
  const res = await request.get('/api/subject_user_answer/get_list', { params: mapAnswerQueryParams(params) })
  return {
    ...res,
    data: extractList(res).map(normalizeAnswer),
    total: extractTotal(res),
  }
}

export async function getAnswerObj(params) {
  const res = await request.get('/api/subject_user_answer/get_obj', { params })
  return {
    ...res,
    data: normalizeAnswer(extractObj(res)),
  }
}

export function setAnswer(id, data) {
  return request.post('/api/subject_user_answer/set', data, { params: { subject_user_answer_id: id } })
}

export function addUserAnswer(data) {
  return request.post('/api/subject_user_answer/add', data)
}

export function exportAnswer(params) {
  return request.get('/api/subject_user_answer/export_db', {
    params: mapAnswerQueryParams(params),
    responseType: 'blob',
  })
}
