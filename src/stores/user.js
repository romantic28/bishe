import { defineStore } from 'pinia'
import { getToken, setToken, removeToken, getUserInfo, setUserInfo, removeUserInfo } from '@/utils/auth'
import { getLoginState, logout } from '@/api/auth'

export const useUserStore = defineStore('user', {
  state: () => ({
    token: getToken() || '',
    userInfo: getUserInfo() || null,
  }),

  getters: {
    isLoggedIn: (state) => !!state.token,
    role: (state) => state.userInfo?.user_group || state.userInfo?.userGroup || '',
    userId: (state) =>
      state.userInfo?.userId ?? state.userInfo?.user_id ?? state.userInfo?.id ?? null,
    studentId: (state) => state.userInfo?.student_users_id || state.userInfo?.student_id || state.userInfo?.studentId || null,
    nickname: (state) => state.userInfo?.nickname || state.userInfo?.username || '',
    avatar: (state) => state.userInfo?.avatar || '',
  },

  actions: {
    // 登录成功后保存信息
    setLoginInfo(info) {
      this.token = info.token
      this.userInfo = info
      setToken(info.token)
      setUserInfo(info)
    },

    // 更新本地用户信息并持久化
    patchUserInfo(patch) {
      this.userInfo = { ...(this.userInfo || {}), ...(patch || {}) }
      setUserInfo(this.userInfo)
    },

    // 从服务端刷新用户信息
    async refreshState() {
      try {
        const res = await getLoginState()
        if (res.result?.obj) {
          const obj = res.result.obj
          this.token = obj.token
          this.userInfo = { ...this.userInfo, ...obj }
          setToken(obj.token)
          setUserInfo(this.userInfo)
        }
      } catch {
        this.logout()
      }
    },

    // 退出登录
    async logout() {
      try {
        await logout()
      } catch {}
      this.token = ''
      this.userInfo = null
      removeToken()
      removeUserInfo()
    },

    // 本地清除（Token 过期时调用）
    clearLocal() {
      this.token = ''
      this.userInfo = null
      removeToken()
      removeUserInfo()
    },
  },
})
