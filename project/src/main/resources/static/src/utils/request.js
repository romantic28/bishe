import axios from 'axios'
import { ElMessage } from 'element-plus'
import NProgress from 'nprogress'
import { getToken, clearAuth } from './auth'
import router from '../router'

// baseURL 设为空字符串，使请求走相对路径，由 Vite dev server 代理转发到后端
// 生产环境下需通过 nginx 等反向代理处理 /api、/user、/user_group 路径
const request = axios.create({
  baseURL: '',
  timeout: 15000,
})

/**
 * 参数名映射：将前端惯用参数名转换为后端 FindConfig 对应参数名
 *
 * 后端 select() 逻辑：
 *   - field   = SELECT 字段（为空则 SELECT *，有值则当聚合字段用）
 *   - orderby = 直接拼入 ORDER BY 子句，例如 "hits desc" 或 "create_time asc"
 *   - page    = 页码
 *   - size    = 每页条数
 *   - like    = 是否模糊查询（1=是）
 *
 * 前端传入约定：
 *   - limit  → size
 *   - sort   + order → orderby（合并为 "sort order"，如 "hits desc"）
 */
function transformParams(params) {
  if (!params) return params
  const result = { ...params }

  // limit → size
  if ('limit' in result) {
    result.size = result.limit
    delete result.limit
  }

  // sort + order → orderby（合并，如 "hits desc"）
  const sortField = result.sort || result.orderby
  const sortDir = result.order
  if (sortField) {
    result.orderby = sortDir ? `${sortField} ${sortDir}` : sortField
  }
  delete result.sort
  delete result.order

  return result
}

// 请求拦截器
request.interceptors.request.use(
  (config) => {
    NProgress.start()
    const token = getToken()
    if (token) {
      config.headers['x-auth-token'] = token
    }
    // 自动转换参数名以匹配后端 FindConfig
    if (config.params) {
      config.params = transformParams(config.params)
    }
    return config
  },
  (error) => {
    NProgress.done()
    return Promise.reject(error)
  }
)

// 响应拦截器
request.interceptors.response.use(
  (response) => {
    NProgress.done()
    const data = response.data
    // 业务错误
    if (data.error) {
      const code = data.error.code
      const msg = data.error.message || '操作失败'
      if (code === 10000) {
        ElMessage.error('登录已过期，请重新登录')
        clearAuth()
        router.push('/login')
        return Promise.reject(new Error(msg))
      }
      ElMessage.error(msg)
      return Promise.reject(new Error(msg))
    }
    return data
  },
  (error) => {
    NProgress.done()
    if (error.response) {
      const status = error.response.status
      const msgMap = {
        401: '未授权，请登录',
        403: '拒绝访问',
        404: '请求地址不存在',
        500: '服务器内部错误',
      }
      ElMessage.error(msgMap[status] || `请求失败 ${status}`)
    } else {
      ElMessage.error('网络连接异常，请检查网络')
    }
    return Promise.reject(error)
  }
)

export default request
