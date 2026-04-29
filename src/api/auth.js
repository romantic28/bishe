import request from '@/utils/request'

/**
 * 用户注册
 */
export function register(data) {
  return request.post('/user/register', data)
}

/**
 * 用户登录
 */
export function login(data) {
  return request.post('/user/login', data)
}

/**
 * 获取当前登录态
 */
export function getLoginState() {
  return request.get('/user/state')
}

/**
 * 退出登录
 */
export function logout() {
  return request.get('/user/quit')
}

/**
 * 修改密码
 */
export function changePassword(data) {
  return request.post('/user/change_password', data)
}

/**
 * 找回密码
 */
export function forgetPassword(data) {
  return request.post('/user/forget_password', data)
}
