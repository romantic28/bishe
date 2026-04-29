import { createRouter, createWebHistory } from 'vue-router'
import { getToken } from '@/utils/auth'
import NProgress from 'nprogress'
import authRoutes from './modules/auth'
import homeRoutes from './modules/home'
import studentRoutes from './modules/student'
import teacherRoutes from './modules/teacher'
import adminRoutes from './modules/admin'

const routes = [
  ...authRoutes,
  ...homeRoutes,
  ...studentRoutes,
  ...teacherRoutes,
  ...adminRoutes,
  {
    path: '/:pathMatch(.*)*',
    name: 'NotFound',
    component: () => import('@/views/NotFoundView.vue'),
  },
]

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes,
})

// 不需要登录即可访问的路径前缀
const PUBLIC_PREFIXES = [
  '/login',
  '/register',
  '/forgot-password',
  '/courses',
  '/course/',
  '/notice/detail/',
]

function isPublicPath(path) {
  if (path === '/') return true
  return PUBLIC_PREFIXES.some((prefix) => path === prefix || path.startsWith(prefix))
}

router.beforeEach((to, from, next) => {
  NProgress.start()
  const token = getToken()

  if (!token && !isPublicPath(to.path)) {
    next({ path: '/login', query: { redirect: to.fullPath } })
  } else {
    next()
  }
})

router.afterEach(() => {
  NProgress.done()
})

export default router
