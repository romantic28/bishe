export default [
  {
    path: '/admin',
    component: () => import('@/layouts/AdminLayout.vue'),
    redirect: '/admin/dashboard',
    children: [
      {
        path: 'dashboard',
        name: 'AdminDashboard',
        component: () => import('@/views/admin/DashboardView.vue'),
        meta: { title: '控制台' },
      },
      // /admin/users/students => AdminLayout 菜单项
      {
        path: 'users/students',
        name: 'Students',
        component: () => import('@/views/admin/StudentsView.vue'),
        meta: { title: '学生管理' },
      },
      {
        path: 'users/teachers',
        name: 'Teachers',
        component: () => import('@/views/admin/TeachersView.vue'),
        meta: { title: '教师审核' },
      },
      {
        path: 'courses',
        name: 'AdminCourses',
        component: () => import('@/views/admin/CoursesView.vue'),
        meta: { title: '课程审核' },
      },
      {
        path: 'analytics',
        name: 'AdminAnalytics',
        component: () => import('@/views/admin/AnalyticsView.vue'),
        meta: { title: '数据统计' },
      },
      {
        path: 'announcements',
        name: 'Announcements',
        component: () => import('@/views/admin/AnnouncementsView.vue'),
        meta: { title: '公告管理' },
      },
      {
        path: 'slides',
        name: 'Slides',
        component: () => import('@/views/admin/SlidesView.vue'),
        meta: { title: '轮播图管理' },
      },
    ],
  },
]
