import request from '@/utils/request'

/**
 * 上传文件，返回 { result: { url: '/api/upload/xxx' } }
 */
export function uploadFile(file, resource = 'upload') {
  const form = new FormData()
  form.append('file', file)
  return request.post(`/api/${resource}/upload`, form, {
    headers: { 'Content-Type': 'multipart/form-data' },
  })
}

/**
 * 获取文件访问完整路径
 */
export function getUploadUrl(path) {
  if (!path) return ''
  if (path.startsWith('http')) return path
  return path
}
