export default [
  {
    path: '/student',
    component: () => import('@/layouts/StudentLayout.vue'),
    redirect: '/student/dashboard',
    children: [
      {
        path: 'dashboard',
        name: 'StudentDashboard',
        component: () => import('@/views/student/DashboardView.vue'),
        meta: { title: '学习中心' },
      },
      {
        path: 'messages',
        name: 'StudentMessages',
        component: () => import('@/views/common/MessageCenterView.vue'),
        meta: { title: '消息中心' },
      },
      {
        path: 'learn',
        name: 'Learn',
        component: () => import('@/views/student/LearnView.vue'),
        meta: { title: '学习' },
      },
      // 带课程ID的学习路径（从课程详情/仪表板跳转）
      {
        path: 'learn/:id',
        name: 'LearnCourse',
        component: () => import('@/views/student/LearnView.vue'),
        meta: { title: '学习' },
      },
      {
        path: 'materials',
        name: 'Materials',
        component: () => import('@/views/student/MaterialsView.vue'),
        meta: { title: '学习资料' },
      },
      {
        path: 'assignments',
        name: 'Assignments',
        component: () => import('@/views/student/AssignmentsView.vue'),
        meta: { title: '我的作业' },
      },
      {
        path: 'assignments/:id',
        name: 'AssignmentDetail',
        component: () => import('@/views/student/AssignmentDetailView.vue'),
        meta: { title: '作业详情' },
      },
      {
        path: 'exams',
        name: 'Exams',
        component: () => import('@/views/student/ExamsView.vue'),
        meta: { title: '在线测试' },
      },
      {
        path: 'exam/:id',
        name: 'ExamDetail',
        component: () => import('@/views/student/ExamDetailView.vue'),
        meta: { title: '考试详情' },
      },
      {
        path: 'scores',
        name: 'Scores',
        component: () => import('@/views/student/ScoresView.vue'),
        meta: { title: '我的成绩' },
      },
      {
        path: 'wrong-book',
        name: 'WrongBook',
        component: () => import('@/views/student/WrongBookView.vue'),
        meta: { title: '错题本' },
      },
      {
        path: 'wrong-book/:id',
        name: 'WrongBookDetail',
        component: () => import('@/views/student/WrongBookDetailView.vue'),
        meta: { title: '错题详情' },
      },
      {
        path: 'discuss',
        name: 'Discuss',
        component: () => import('@/views/student/DiscussView.vue'),
        meta: { title: '讨论' },
      },
      {
        path: 'checkin',
        name: 'Checkin',
        component: () => import('@/views/student/CheckinView.vue'),
        meta: { title: '学习打卡' },
      },
      {
        path: 'profile',
        name: 'StudentProfile',
        component: () => import('@/views/student/ProfileView.vue'),
        meta: { title: '个人信息' },
      },
    ],
  },
]
