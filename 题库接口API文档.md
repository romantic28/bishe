# 题库相关接口 API 文档

> **Base URL**：`http://localhost:5003`
>
> **路由规则**：所有 `/api/**` 请求经 Spring Cloud Gateway（端口 5003）转发至 `app-project` 服务（端口 5000）。
>
> **认证方式**：登录后获得 `token`，所有需鉴权的写操作接口须在请求头中携带：
> ```
> x-auth-token: <token>
> ```

---

## 通用响应格式

**成功（单条对象）**
```json
{ "result": { "obj": { ... } } }
```

**成功（列表 / 分页）**
```json
{
  "result": {
    "list": [ ... ],
    "count": 100
  }
}
```

**成功（数值）**
```json
{ "result": 1 }
```

**失败**
```json
{
  "error": {
    "code": 30000,
    "message": "错误描述"
  }
}
```

---

## 模块概述

题库功能涉及以下四张核心表：

| 表名 | 路由前缀 | 说明 |
|------|----------|------|
| `subject` | `/api/subject` | 科目管理（题库所属科目分类） |
| `exam_question_database` | `/api/exam_question_database` | 题库管理（题目总仓库） |
| `subject_exam` | `/api/subject_exam` | 在线测试（试卷管理） |
| `subject_exam_question` | `/api/subject_exam_question` | 试卷题目（试卷与题目的关联） |

---

## 一、科目管理 `/api/subject`

> 科目是题库的顶层分类，每道题目和每张试卷均归属于某个科目。管理员和教师均可对科目进行维护。

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `subject_id` | Integer | 主键 ID（自增） |
| `name` | String | 科目名称 |
| `create_time` | Timestamp | 创建时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 1.1 新增科目

**使用场景**：管理员或教师在系统中新增一门学科分类，后续题库和试卷均可绑定该科目。

**POST** `/api/subject/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| name | String | 是 | 科目名称，如"数学"、"语文" |

请求示例：
```json
{
  "name": "高等数学"
}
```

Response：
```json
{ "result": 1 }
```

---

### 1.2 修改科目

**使用场景**：对已有科目名称进行更正或调整。

**POST** `/api/subject/set`

Query 参数：`subject_id=<id>`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| name | String | 新的科目名称 |

请求示例：
```
POST /api/subject/set?subject_id=1
Body: { "name": "高等数学（修订版）" }
```

Response：
```json
{ "result": 1 }
```

---

### 1.3 删除科目

**使用场景**：管理员删除不再使用的科目分类（注意：删除前应确认该科目下无关联题目和试卷）。

**GET / POST** `/api/subject/del`

Query 参数：`subject_id=<id>`

Response：
```json
{ "result": 1 }
```

---

### 1.4 查询单个科目

**使用场景**：根据科目 ID 获取某科目详情，常用于编辑前回填表单数据。

**GET** `/api/subject/get_obj`

Query 参数：

| 参数 | 说明 |
|------|------|
| subject_id | 主键精确查询 |
| name | 按科目名称查询 |

请求示例：
```
GET /api/subject/get_obj?subject_id=1
```

Response：
```json
{
  "result": {
    "obj": {
      "subject_id": 1,
      "name": "科目1",
      "create_time": "2026-02-13 14:08:35",
      "update_time": "2026-02-13 14:08:35"
    }
  }
}
```

---

### 1.5 查询科目列表（分页）

**使用场景**：在题库管理、试卷管理的下拉选择框中加载科目列表；也用于管理员后台展示所有科目。

**GET** `/api/subject/get_list`

Query 参数：

| 参数 | 类型 | 说明 |
|------|------|------|
| page | Integer | 页码，默认 1 |
| limit | Integer | 每页条数，默认 10 |
| name | String | 按科目名称模糊筛选 |
| sort | String | 排序字段，如 `create_time` |
| order | String | `asc` / `desc` |

请求示例：
```
GET /api/subject/get_list?page=1&limit=10
```

Response：
```json
{
  "result": {
    "list": [
      { "subject_id": 1, "name": "科目1", "create_time": "2026-02-13 14:08:35" }
    ],
    "count": 1
  }
}
```

---

### 1.6 统计科目数量

**使用场景**：后台首页统计科目总数，用于数据概览卡片展示。

**GET** `/api/subject/count`

Response：
```json
{ "result": 5 }
```

---

## 二、题库管理 `/api/exam_question_database`

> 题库是存放所有试题的总仓库。管理员和教师可对题库进行增删改查、导入导出操作。学生无权直接访问题库原始数据，只能在参加考试时看到试卷中的题目。

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `exam_question_id` | Integer | 主键 ID（自增） |
| `subject_name` | String | 所属科目名称 |
| `type` | String | 题目类型：`单选题` / `多选题` / `判断题` / `填空题` / `主观题` |
| `title` | String | 题目内容 |
| `question_item` | String | 选项内容（每个选项以 `\n` 分隔；填空题和主观题此字段为空） |
| `answer` | String | 参考答案（多选题各答案以 `\|` 分隔，如 `A. 选项1\|C. 选项3`） |
| `score` | Double | 该题分值 |
| `create_time` | Timestamp | 创建时间 |
| `update_time` | Timestamp | 更新时间 |

**题目类型枚举值**：

| type 值 | 说明 | question_item 格式 | answer 格式 |
|---------|------|-------------------|-------------|
| `单选题` | 四选一 | `A. xxx\nB. xxx\nC. xxx\nD. xxx` | `B. xxx`（单个） |
| `多选题` | 多项选择 | 同上 | `A. xxx\|C. xxx`（竖线分隔） |
| `判断题` | 对/错 | `A.是\nB.否` | `A.是` 或 `B.否` |
| `填空题` | 填写答案 | 空字符串 | 填写内容文本 |
| `主观题` | 简答/论述 | 空字符串 | 参考答案文本 |

---

### 2.1 新增题目

**使用场景**：教师在题库中手动录入新题目，录入后可在组卷时被引用。

**POST** `/api/exam_question_database/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject_name | String | 是 | 所属科目名称 |
| type | String | 是 | 题目类型（见枚举值说明） |
| title | String | 是 | 题目内容 |
| question_item | String | 否 | 选项内容（单选/多选/判断题必填） |
| answer | String | 是 | 参考答案 |
| score | Double | 是 | 该题分值 |

请求示例（新增单选题）：
```json
{
  "subject_name": "科目1",
  "type": "单选题",
  "title": "以下哪种颜色不属于三原色？",
  "question_item": "A. 红色\nB. 绿色\nC. 紫色\nD. 蓝色",
  "answer": "C. 紫色",
  "score": 10
}
```

请求示例（新增填空题）：
```json
{
  "subject_name": "科目1",
  "type": "填空题",
  "title": "计算机中最小的存储单位是______。",
  "question_item": "",
  "answer": "位（bit）",
  "score": 5
}
```

Response：
```json
{ "result": 1 }
```

---

### 2.2 修改题目

**使用场景**：教师发现题目内容有误或需要调整答案/分值时进行修改。

**POST** `/api/exam_question_database/set`

Query 参数：`exam_question_id=<id>`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：传入需要修改的字段即可（无需传全量字段）。

请求示例：
```
POST /api/exam_question_database/set?exam_question_id=3
Body: { "answer": "C. 紫色", "score": 12 }
```

Response：
```json
{ "result": 1 }
```

---

### 2.3 删除题目

**使用场景**：管理员或教师删除题库中错误或已废弃的题目。删除前应确认该题未被已发布的试卷引用。

**GET / POST** `/api/exam_question_database/del`

Query 参数：`exam_question_id=<id>`

Response：
```json
{ "result": 1 }
```

---

### 2.4 查询单道题目详情

**使用场景**：在题目编辑页面回填表单内容，或答题时后端获取题目详细信息。

**GET** `/api/exam_question_database/get_obj`

Query 参数（任选其一或组合）：

| 参数 | 说明 |
|------|------|
| exam_question_id | 按主键精确查询 |
| subject_name | 按科目名称查询 |
| type | 按题型查询 |

请求示例：
```
GET /api/exam_question_database/get_obj?exam_question_id=3
```

Response：
```json
{
  "result": {
    "obj": {
      "exam_question_id": 3,
      "subject_name": "科目1",
      "type": "单选题",
      "title": "以下哪种颜色不属于三原色？",
      "question_item": "A. 红色\nB. 绿色\nC. 紫色\nD. 蓝色",
      "answer": "C. 紫色",
      "score": 10.0,
      "create_time": "2026-02-13 14:08:35",
      "update_time": "2026-02-13 14:08:35"
    }
  }
}
```

---

### 2.5 查询题库列表（分页）— 核心接口

**使用场景**：
- 教师在题库管理页面浏览、检索所有题目；
- 组卷时从题库中按科目/题型筛选题目添加到试卷；
- 管理员审核或批量管理题目。

**GET** `/api/exam_question_database/get_list`

Query 参数：

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| page | Integer | 否 | 页码，默认 1 |
| limit | Integer | 否 | 每页条数，默认 10 |
| subject_name | String | 否 | 按科目名称过滤 |
| type | String | 否 | 按题型过滤（单选题 / 多选题 / 判断题 / 填空题 / 主观题） |
| title | String | 否 | 按题目内容关键词模糊搜索 |
| sort | String | 否 | 排序字段，如 `create_time` |
| order | String | 否 | `asc` / `desc` |

典型调用示例：
```
# 查询全部题目（分页）
GET /api/exam_question_database/get_list?page=1&limit=10

# 按科目筛选
GET /api/exam_question_database/get_list?subject_name=科目1&page=1&limit=20

# 按科目 + 题型筛选（组卷场景）
GET 