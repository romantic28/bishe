import dayjs from 'dayjs'

/**
 * 格式化日期时间
 */
export function formatDate(date, fmt = 'YYYY-MM-DD') {
  if (!date) return '-'
  return dayjs(date).format(fmt)
}

export function formatDateTime(date) {
  return formatDate(date, 'YYYY-MM-DD HH:mm:ss')
}

/**
 * 拼接文件完整 URL
 */
export function getFileUrl(path) {
  if (!path) return ''
  if (path.startsWith('http')) return path
  return path
}

/**
 * 获取头像 URL，无头像时返回 undefined，让 el-avatar 使用内置 icon 兜底
 */
export function getAvatarUrl(path) {
  if (!path) return undefined
  return getFileUrl(path)
}

/**
 * 防抖
 */
export function debounce(fn, delay = 300) {
  let timer = null
  return function (...args) {
    clearTimeout(timer)
    timer = setTimeout(() => fn.apply(this, args), delay)
  }
}

/**
 * 深拷贝
 */
export function deepClone(obj) {
  return JSON.parse(JSON.stringify(obj))
}

/**
 * 将秒转为 mm:ss 格式
 */
export function secondsToTime(sec) {
  const m = Math.floor(sec / 60).toString().padStart(2, '0')
  const s = Math.floor(sec % 60).toString().padStart(2, '0')
  return `${m}:${s}`
}
