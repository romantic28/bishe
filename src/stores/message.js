import { defineStore } from 'pinia'
import { getMyUnreadCount } from '@/api/message'

function extractUnreadCount(res) {
  const result = res?.result
  if (typeof result === 'number') return result
  if (typeof result?.count === 'number') return result.count
  if (typeof result?.unread_count === 'number') return result.unread_count
  if (typeof result?.total === 'number') return result.total
  if (typeof result?.obj === 'number') return result.obj
  if (typeof res?.count === 'number') return res.count
  return 0
}

export const useMessageStore = defineStore('message', {
  state: () => ({
    unreadCount: 0,
  }),

  actions: {
    async refreshUnreadCount() {
      try {
        const res = await getMyUnreadCount()
        this.unreadCount = extractUnreadCount(res)
      } catch {
        this.unreadCount = 0
      }
    },

    setUnreadCount(count) {
      this.unreadCount = Math.max(0, Number(count) || 0)
    },

    decreaseUnread(step = 1) {
      this.unreadCount = Math.max(0, this.unreadCount - step)
    },

    clearUnread() {
      this.unreadCount = 0
    },
  },
})
