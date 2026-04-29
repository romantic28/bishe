import { defineStore } from 'pinia'
import { getCategoryList } from '@/api/course'

export const useCourseStore = defineStore('course', {
  state: () => ({
    categories: [],
    categoriesLoaded: false,
  }),

  actions: {
    async fetchCategories() {
      if (this.categoriesLoaded) return
      try {
        const res = await getCategoryList({ page: 1, limit: 100 })
        this.categories = res.result?.list || []
        this.categoriesLoaded = true
      } catch {}
    },
  },
})
