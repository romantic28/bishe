# 学智云 · 学生自主学习平台 - 前端项目

## 📋 项目概述

基于 Vue 3 + Vite + Element Plus 的学生自主学习平台前端，支持学生、教师、管理员三端功能。

## 🏗️ 项目结构

```
src/
├── api/                    # API 接口封装（按模块）
│   ├── auth.js            # 认证接口
│   ├── user.js            # 用户管理
│   ├── course.js          # 课程管理
│   ├── exam.js            # 作业与测试
│   ├── learn.js           # 学习行为与资源
│   ├── interact.js        # 互动（评论、点赞、收藏）
│   ├── notice.js          # 公告与通知
│   └── upload.js          # 文件上传
├── components/            # 公共组件
│   ├── CourseCard.vue     # 课程卡片
│   ├── CommentSection.vue # 评论区
│   └── ...
├── layouts/               # 布局组件
│   ├── FrontLayout.vue    # 前台布局
│   ├── StudentLayout.vue  # 学生端布局
│   ├── TeacherLayout.vue  # 教师端布局
│   └── AdminLayout.vue    # 管理员端布局
├── router/                # 路由配置
│   └── index.js           # 多角色路由守卫
├── stores/                # Pinia 状态管理
│   ├── user.js            # 用户状态
│   └── course.js          # 课程状态
├── styles/                # 全局样式
│   └── global.scss        # CSS 变量与工具类
├── utils/                 # 工具函数
│   ├── request.js         # Axios 封装
│   ├── auth.js            # Token 管理
│   └── index.js           # 通用工具
├── views/                 # 页面组件
│   ├── auth/              # 认证页面（登录、注册、找回密码）
│   ├── home/              # 前台页面（首页、课程列表、课程详情）
│   ├── student/           # 学生端页面（学习中心、在线学习、作业、测试、打卡等）
│   ├── teacher/           # 教师端页面（工作台、课程管理、作业批改、数据分析）
│   └── admin/             # 管理员端页面（控制台、用户管理、课程审核、数据统计）
├── App.vue                # 根组件
└── main.js                # 入口文件
```

## 🚀 快速开始

### 1. 安装依赖
```bash
npm install
```

### 2. 启动开发服务器
```bash
npm run dev
```
访问 `http://localhost:3000`

### 3. 生产构建
```bash
npm run build
```

## 📦 核心依赖

| 包名 | 版本 | 说明 |
|------|------|------|
| vue | ^3.4.0 | 前端框架 |
| vite | ^5.2.0 | 构建工具 |
| element-plus | ^2.6.0 | UI 组件库 |
| vue-router | ^4.3.0 | 路由管理 |
| pinia | ^2.1.7 | 状态管理 |
| axios | ^1.6.0 | HTTP 客户端 |
| echarts | ^5.4.3 | 数据可视化 |
| video.js | ^8.10.0 | 视频播放 |
| dayjs | ^1.11.10 | 日期处理 |
| nprogress | ^0.2.0 | 进度条 |

## 🔐 认证流程

1. **登录/注册** → 获取 Token
2. **Token 存储** → localStorage 中的 `x-auth-token`
3. **请求拦截** → 自动在 Header 中注入 Token
4. **响应拦截** → 处理 Token 过期（错误码 10000）
5. **路由守卫** → 验证登录状态与角色权限

## 🎯 功能模块

### 学生端
- ✅ 课程浏览与选择
- ✅ 在线学习（视频播放、进度追踪）
- ✅ 作业提交与查看
- ✅ 在线测试
- ✅ 学习打卡
- ✅ 学习资料下载
- ✅ 个人信息管理
- ✅ 课程讨论区

### 教师端
- ✅ 课程创建与管理
- ✅ 作业布置与批改
- ✅ 学生学习行为分析
- ✅ 教学数据报表
- ✅ 个人信息管理

### 管理员端
- ✅ 学生用户管理（启用/禁用/删除）
- ✅ 教师审核
- ✅ 课程审核
- ✅ 数据统计大屏
- ✅ 公告管理
- ✅ 轮播图管理
- ✅ Excel 导入导出

## 🔌 API 基础配置

**Base URL**: `http://localhost:5003`

**请求头**:
```javascript
{
  'x-auth-token': '<token>',
  'Content-Type': 'application/json'
}
```

**响应格式**:
```javascript
// 成功
{ "result": { ...data } }

// 失败
{ "error": { "code": 30000, "message": "错误描述" } }
```

## 🎨 设计系统

### 色彩体系
- **主色**: `#3b5bdb` (蓝色)
- **辅助色**: `#f59f00` (橙色)
- **成功**: `#2f9e44` (绿色)
- **危险**: `#e03131` (红色)

### 圆角规范
- `--radius-sm`: 6px
- `--radius-md`: 10px
- `--radius-lg`: 16px

### 阴影规范
- `--shadow-sm`: 轻阴影
- `--shadow-md`: 中阴影
- `--shadow-lg`: 重阴影

## 📱 响应式设计

- 桌面端: 1200px 及以上
- 平板: 768px - 1199px
- 手机: 小于 768px

## 🔄 状态管理 (Pinia)

### User Store
```javascript
useUserStore()
  .isLoggedIn      // 是否已登录
  .role            // 用户角色（学生/教师/管理员）
  .userId          // 用户 ID
  .nickname        // 昵称
  .avatar          // 头像
  .setLoginInfo()  // 设置登录信息
  .logout()        // 退出登录
```

### Course Store
```javascript
useCourseStore()
  .categories      // 课程分类列表
  .fetchCategories() // 加载分类
```

## 🛠️ 开发建议

1. **组件复用**: 优先使用 Element Plus 组件
2. **API 调用**: 统一通过 `src/api/*` 模块
3. **样式**: 使用 CSS 变量保持一致性
4. **路由**: 利用路由守卫进行权限控制
5. **错误处理**: 使用 ElMessage 统一提示

## 📝 常见任务

### 添加新页面
1. 在 `src/views/` 对应目录创建 `.vue` 文件
2. 在 `src/router/index.js` 中添加路由
3. 在对应布局的菜单中添加导航

### 调用新 API
1. 在 `src/api/` 中创建或编辑模块
2. 导出接口函数
3. 在组件中导入并调用

### 添加全局样式
1. 编辑 `src/styles/global.scss`
2. 使用 CSS 变量保持一致性

## 🐛 调试技巧

- **Vue DevTools**: 浏览器扩展，调试组件状态
- **Network**: 检查 API 请求与响应
- **Console**: 查看错误日志
- **Vite HMR**: 热更新开发体验

## 📚 相关文档

- [Vue 3 官方文档](https://vuejs.org/)
- [Element Plus 文档](https://element-plus.org/)
- [Vite 文档](https://vitejs.dev/)
- [Pinia 文档](https://pinia.vuejs.org/)

## 📞 技术支持

如有问题，请检查：
1. 后端服务是否正常运行（端口 5003）
2. Token 是否有效
3. 浏览器控制台是否有错误信息
4. 网络连接是否正常

---

**项目启动时间**: 2024年
**最后更新**: 2024年
