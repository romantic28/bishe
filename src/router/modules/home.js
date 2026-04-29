export default [
  {
    path: '/',
    component: () => import('@/layouts/FrontLayout.vue'),
    children: [
      {
        path: '',
        name: 'HomeView',
        component: () => import('@/views/home/HomeView.vue'),
        meta: { title: '首页' },
      },
      {
        path: 'notice/detail/:id',
        name: 'NoticeDetail',
        component: () => import('@/views/home/NoticeDetailView.vue'),
        meta: { title: '公告详情' },
      },
      {
        path: 'courses',
        name: 'CourseList',
        component: () => import('@/views/home/CourseListView.vue'),
        meta: { title: '课程列表' },
      },
      // 兼容两种路径写法: /courses/:id 和 /course/:id
      {
        path: 'courses/:id',
        name: 'CourseDetail',
        component: () => import('@/views/home/CourseDetailView.vue'),
        meta: { title: '课程详情' },
      },
      {
        path: 'course/:id',
        name: 'CourseDetailAlt',
        component: () => import('@/views/home/CourseDetailView.vue'),
        meta: { title: '课程详情' },
      },
    ],
  },
]
