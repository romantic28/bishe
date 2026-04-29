# 教学考试系统前端 - 阶段性开发完成

## 📋 项目概述

这是一个基于Vue 3 + Vite的教学考试系统前端应用。系统已完成**第一阶段**和**第二阶段**的开发，实现了教师端的试卷管理、题库管理、答卷批改等核心功能，以及学生端的成绩查看功能。

## ✨ 已完成功能

### 第一阶段：教师端基础功能 ✅

#### 🎓 科目管理 (`/teacher/subjects`)
- 科目列表展示（分页）
- 新增科目
- 编辑科目
- 删除科目

#### 📚 题库管理 (`/teacher/question-bank`)
- 题目列表展示（分页、按科目/题型筛选）
- 新增题目（支持4种题型：单选、多选、判断、简答）
- 编辑题目
- 删除题目
- 题目预览

#### 📝 试卷管理 (`/teacher/exams`)
- 试卷列表展示（分页、按科目/状态筛选）
- 创建试卷 (`/teacher/exams/create`)
- 编辑试卷 (`/teacher/exams/:id/edit`)
- 试卷详情 (`/teacher/exams/:id`)
- 管理试卷题目（添加、删除）
- 自动计算试卷总分

### 第二阶段：批改核心功能 ✅

#### ✏️ 答卷批改 (`/teacher/exams/:id/submissions`)
- 答卷列表展示（分页、按评分状态筛选）
- 批改答卷 (`/teacher/exams/:id/submissions/:answerId/grade`)
- 客观题自动判分
- 主观题手动评分
- 添加总体评语
- 导出答卷Excel

#### 📊 学生成绩查看 (`/student/scores`)
- 成绩列表展示（分页）
- 成绩详情查看
- 待批改/已批改状态区分

## 🚀 快速开始

### 安装依赖
```bash
npm install
```

### 启动开发服务器
```bash
npm run dev
```

### 构建生产版本
```bash
npm run build
```

## 📁 项目结构

```
src/
├── api/                          # API模块
│   ├── subject.js               # 科目管理API
│   ├── question.js              # 题库、试卷、答卷API
│   └── ...
├── components/                  # 可复用组件
│   ├── QuestionDialog.vue       # 题目编辑对话框
│   ├── QuestionPreview.vue      # 题目预览
│   ├── QuestionSelector.vue     # 题目选择器
│   └── ...
├── views/                       # 页面组件
│   ├── teacher/
│   │   ├── SubjectsView.vue
│   │   ├── QuestionBankView.vue
│   │   ├── ExamsView.vue
│   │   ├── ExamCreateView.vue
│   │   ├── ExamDetailView.vue
│   │   ├── SubmissionsView.vue
│   │   ├── GradeView.vue
│   │   └── ...
│   ├── student/
│   │   ├── ScoresView.vue
│   │   └── ...
│   └── ...
├── router/                      # 路由配置
│   ├── index.js
│   └── modules/
│       ├── teacher.js
│       ├── student.js
│       └── ...
├── stores/                      # Pinia状态管理
├── layouts/                     # 布局组件
├── styles/                      # 全局样式
└── utils/                       # 工具函数
```

## 🔧 技术栈

- **框架**: Vue 3 (Composition API)
- **构建工具**: Vite
- **路由**: Vue Router 4
- **状态管理**: Pinia
- **UI库**: Element Plus
- **HTTP客户端**: Axios
- **样式**: SCSS
- **其他**: ECharts, NProgress, Dayjs, XLSX

## 📊 开发统计

| 指标 | 数量 |
|------|------|
| 新增页面 | 8个 |
| 新增组件 | 3个 |
| 新增API模块 | 2个 |
| 新增路由 | 8条 |
| 总代码行数 | 2,858行 |
| 文档行数 | 760行 |

## 📚 文档

- [开发完成总结](./开发完成总结.md) - 详细的开发工作总结
- [快速开始指南](./快速开始指南.md) - API调用和使用指南
- [开发检查清单](./开发检查清单.md) - 功能完整性检查
- [项目总结报告](./项目总结报告.md) - 项目总体总结

## 🎯 核心业务流程

### 教师创建试卷流程
1. 创建科目 (`/teacher/subjects`)
2. 添加题目到题库 (`/teacher/question-bank`)
3. 创建试卷 (`/teacher/exams/create`)
4. 为试卷添加题目 (`/teacher/exams/:id/edit`)
5. 发布试卷

### 学生参加考试流程
1. 查看试卷列表 (`/student/exams`)
2. 进入答题页面 (`/student/exams/:id`)
3. 答题并提交
4. 查看成绩 (`/student/scores`)

### 教师批改答卷流程
1. 查看答卷列表 (`/teacher/exams/:id/submissions`)
2. 进入批改页面 (`/teacher/exams/:id/submissions/:answerId/grade`)
3. 评分主观题
4. 添加评语
5. 保存评分

## 🔐 权限控制

- 教师只能查看/批改自己的试卷
- 学生只能查看自己的成绩
- 所有写操作需要 `x-auth-token`

## ✅ 质量保证

- ✅ 所有页面都有加载状态
- ✅ 所有表单都有验证
- ✅ 所有操作都有成功/失败提示
- ✅ 所有删除操作都有确认提示
- ✅ 所有列表都支持分页
- ✅ 所有API调用都有错误处理
- ✅ 代码风格统一
- ✅ 组件复用率高

## 🚧 第三阶段待开发

- [ ] 学生端试卷列表增强
  - 显示试卷状态（未开放/进行中/已结束）
  - 显示是否已参加及成绩
  - 按科目筛选
  - 时间检查逻辑

- [ ] 学生端答题页增强
  - 添加题目导航面板
  - 显示答题进度
  - 标记/收藏题目
  - 提交前确认提示
  - 检测主观题自动设置评分状态

## 📝 API调用示例

### 科目管理
```javascript
import { getSubjectList, addSubject, setSubject, delSubject } from '@/api/subject'

// 获取科目列表
const res = await getSubjectList({ page: 1, limit: 10 })

// 新增科目
await addSubject({ subject_name: '数学', subject_desc: '数学科目' })

// 编辑科目
await setSubject(subjectId, { subject_name: '数学' })

// 删除科目
await delSubject({ subject_id: subjectId })
```

### 题库管理
```javascript
import { getQuestionList, addQuestion, setQuestion, delQuestion } from '@/api/question'

// 获取题目列表
const res = await getQuestionList({ page: 1, limit: 10, subject_id: 1 })

// 新增题目
await addQuestion({
  subject_id: 1,
  question_type: '1',
  question_title: '题目内容',
  question_item: JSON.stringify({ A: '选项A', B: '选项B' }),
  question_answer: 'A',
  question_score: 5
})
```

### 试卷管理
```javascript
import { getExamList, addExam, setExam, getExamQuestionList, addExamQuestion } from '@/api/question'

// 获取试卷列表
const res = await getExamList({ page: 1, limit: 10 })

// 创建试卷
const res = await addExam({
  exam_name: '试卷名称',
  subject_id: 1,
  exam_duration: 60,
  open_start: '2024-01-01 10:00:00',
  open_end: '2024-01-01 11:00:00'
})

// 获取试卷题目
const res = await getExamQuestionList({ subject_exam_id: examId })

// 添加题目到试卷
await addExamQuestion({
  subject_exam_id: examId,
  exam_question_database_id: questionId,
  question_order: 1
})
```

### 答卷管理
```javascript
import { getAnswerList, getAnswerObj, setAnswer, exportAnswer } from '@/api/question'

// 获取答卷列表
const res = await getAnswerList({ subject_exam_id: examId, page: 1, limit: 10 })

// 获取单份答卷
const res = await getAnswerObj({ subject_user_answer_id: answerId })

// 保存评分
await setAnswer(answerId, {
  subjective_score: 10,
  score: 95,
  score_state: 1,
  comment_desc: '评语'
})

// 导出答卷
const blob = await exportAnswer({ subject_exam_id: examId })
```

## 🐛 已知问题

暂无已知问题。

## 📞 支持

如有问题或建议，请联系开发团队。

## 📄 许可证

MIT

---

**项目状态**: 第一、二阶段完成 ✅  
**最后更新**: 2024年  
**开发团队**: 前端开发团队
