import request from '@/utils/request'

// ========== 科目管理 /api/subject ==========

function normalizeSubject(subject) {
  if (!subject) return subject
  return {
    ...subject,
    subject_name: subject.subject_name ?? subject.name ?? '',
  }
}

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

export async function getSubjectList(params) {
  const res = await request.get('/api/subject/get_list', { params })
  const list = extractList(res).map(normalizeSubject)
  return {
    ...res,
    data: list,
    total: extractTotal(res),
  }
}

export async function getSubjectObj(params) {
  const res = await request.get('/api/subject/get_obj', { params })
  return {
    ...res,
    data: normalizeSubject(extractObj(res)),
  }
}

export function addSubject(data) {
  return request.post('/api/subject/add', {
    name: data.subject_name,
    subject_desc: data.subject_desc,
  })
}

export function setSubject(id, data) {
  return request.post(
    '/api/subject/set',
    {
      name: data.subject_name,
      subject_desc: data.subject_desc,
    },
    { params: { subject_id: id } }
  )
}

export function delSubject(params) {
  return request.get('/api/subject/del', { params })
}

export function countSubject(params) {
  return request.get('/api/subject/count', { params })
}
