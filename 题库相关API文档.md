# 题库相关 API 接口文档

> **Base URL**：`http://localhost:5003`
>
> **路由规则**：`/api/**` → 转发至 `app-project` 服务（端口 5000）
>
> **认证方式**：登录后获得 `token`，所有需鉴权的接口在请求头中携带：
> ```
> x-auth-token: <token>
> ```

---

## 通用响应格式

**成功（单条）**
```json
{ "result": { "obj": { ... } } }
```

**成功（列表/分页）**
```json
{
  "result": {
    "list": [ ... ],
    "count": 100
  }
}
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

题库功能涉及四张核心表：

| 表名 | 资源路径 | 说明 |
|------|----------|------|
| `subject` | `/api/subject` | 科目管理（数学、英语等） |
| `subject_exam` | `/api/subject_exam` | 试卷管理（某科目的一份试卷） |
| `exam_question_database` | `/api/exam_question_database` | 题库（所有试题的题库） |
| `subject_exam_question` | `/api/subject_exam_question` | 试卷题目（某试卷包含的题目） |

---

## 一、科目管理 `/api/subject`

### 使用场景
- **教师**：创建和管理教学科目（数学、英语、物理等）
- **学生**：查看可选的科目列表
- **系统**：为试卷、题库、错题本等功能提供科目分类

### 用户角色
- 教师（创建、修改、删除科目）
- 学生（查看科目列表）
- 管理员（管理所有科目）

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `subject_id` | Integer | 主键 ID |
| `name` | String | 科目名称（如"数学"、"英语"） |
| `create_time` | Timestamp | 创建时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 1.1 新增科目

**POST** `/api/subject/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| name | String | 是 | 科目名称，长度 2-32 字符 |

Response：
```json
{ "result": 1 }
```

---

### 1.2 修改科目

**POST** `/api/subject/set`

Query 参数：`subject_id=<id>`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| name | String | 科目名称 |

Response：
```json
{ "result": 1 }
```

---

### 1.3 删除科目

**GET / POST** `/api/subject/del`

Query 参数：`subject_id=<id>`

Response：
```json
{ "result": 1 }
```

---

### 1.4 查询单个科目

**GET** `/api/subject/get_obj`

Query 参数（任选其一）：

| 参数 | 说明 |
|------|------|
| subject_id | 按主键查询 |
| name | 按科目名称查询 |

Response：
```json
{
  "result": {
    "obj": {
      "subject_id": 1,
      "name": "数学",
      "create_time": "2024-06-01 10:00:00",
      "update_time": "2024-06-01 10:00:00"
    }
  }
}
```

---

### 1.5 查询科目列表

**GET** `/api/subject/get_list`

Query 参数：

| 参数 | 类型 | 说明 |
|------|------|------|
| page | Integer | 页码，默认 1 |
| limit | Integer | 每页条数，默认 10 |
| name | String | 按科目名称模糊查询 |
| sort | String | 排序字段，如 `create_time` |
| order | String | `asc` / `desc` |

Response：
```json
{
  "result": {
    "list": [
      {
        "subject_id": 1,
        "name": "数学",
        "create_time": "2024-06-01 10:00:00",
        "update_time": "2024-06-01 10:00:00"
      }
    ],
    "count": 2
  }
}
```

---

### 1.6 统计科目数量

**GET** `/api/subject/count`

Response：
```json
{ "result": [5] }
```

---

## 二、试卷管理 `/api/subject_exam`

### 使用场景
- **教师**：创建试卷、设置答题时长、配置开放时间、添加试题
- **学生**：查看可参加的试卷列表、参加考试
- **管理员**：管理所有试卷、查看试卷统计

### 用户角色
- 教师（创建、修改、删除试卷，添加试题）
- 学生（查看试卷列表，参加考试）
- 管理员（管理所有试卷）

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `exam_id` | Integer | 主键 ID |
| `subject_name` | String | 所属科目名称 |
| `name` | String | 试卷名称 |
| `duration` | Integer | 答题时长（分钟） |
| `score` | Double | 试卷总分 |
| `status` | String | 状态（启用/禁用） |
| `user_id` | Integer | 出题教师 ID |
| `open_start` | Timestamp | 开放开始时间 |
| `open_end` | Timestamp | 开放结束时间 |
| `reuse_state` | String | 是否允许多次答题（是/否） |
| `create_time` | Timestamp | 创建时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 2.1 新增试卷

**POST** `/api/subject_exam/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject_name | String | 是 | 科目名称 |
| name | String | 是 | 试卷名称 |
| duration | Integer | 否 | 答题时长（分钟），默认 60 |
| score | Double | 否 | 试卷总分，默认 100 |
| status | String | 否 | 状态，默认"启用" |
| user_id | Integer | 否 | 出题教师 ID |
| open_start | Timestamp | 否 | 开放开始时间 |
| open_end | Timestamp | 否 | 开放结束时间 |
| reuse_state | String | 否 | 是否允许多次答题，默认"否" |

Response：
```json
{ "result": 1 }
```

---

### 2.2 修改试卷

**POST** `/api/subject_exam/set`

Query 参数：`exam_id=<id>`

Request Body（JSON）：传入需要修改的字段即可

Response：
```json
{ "result": 1 }
```

---

### 2.3 删除试卷

**GET / POST** `/api/subject_exam/del`

Query 参数：`exam_id=<id>`

Response：
```json
{ "result": 1 }
```

---

### 2.4 查询单个试卷

**GET** `/api/subject_exam/get_obj`

Query 参数（任选其一或组合）：

| 参数 | 说明 |
|------|------|
| exam_id | 按主键查询 |
| subject_name | 按科目名称查询 |
| name | 按试卷名称查询 |

Response：
```json
{
  "result": {
    "obj": {
      "exam_id": 1,
      "subject_name": "数学",
      "name": "2024年6月月考",
      "duration": 120,
      "score": 150,
      "status": "启用",
      "user_id": 5,
      "open_start": "2024-06-01 08:00:00",
      "open_end": "2024-06-01 18:00:00",
      "reuse_state": "否",
      "create_time": "2024-05-20 10:00:00",
      "update_time": "2024-05-20 10:00:00"
    }
  }
}
```

---

### 2.5 查询试卷列表

**GET** `/api/subject_exam/get_list`

Query 参数：

| 参数 | 类型 | 说明 |
|------|------|------|
| page | Integer | 页码，默认 1 |
| limit | Integer | 每页条数，默认 10 |
| subject_name | String | 按科目名称过滤 |
| name | String | 按试卷名称模糊查询 |
| status | String | 按状态过滤（启用/禁用） |
| user_id | Integer | 按出题教师过滤 |
| sort | String | 排序字段，如 `create_time` |
| order | String | `asc` / `desc` |

Response：
```json
{
  "result": {
    "list": [
      {
        "exam_id": 1,
        "subject_name": "数学",
        "name": "2024年6月月考",
        "duration": 120,
        "score": 150,
        "status": "启用",
        "user_id": 5,
        "open_start": "2024-06-01 08:00:00",
        "open_end": "2024-06-01 18:00:00",
        "reuse_state": "否",
        "create_time": "2024-05-20 10:00:00",
        "update_time": "2024-05-20 10:00:00"
      }
    ],
    "count": 1
  }
}
```

---

### 2.6 统计试卷数量

**GET** `/api/subject_exam/count`

Query 参数：`subject_name=<name>` 或 `status=<status>`

Response：
```json
{ "result": [5] }
```

---

## 三、题库管理 `/api/exam_question_database`

### 使用场景
- **教师**：维护题库，添加、编辑、删除试题
- **系统**：为试卷出题提供题目来源
- **学生**：查看题库中的试题（可选）

### 用户角色
- 教师（创建、修改、删除题库题目）
- 管理员（管理所有题库）

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `exam_question_id` | Integer | 主键 ID |
| `subject_name` | String | 科目名称 |
| `type` | String | 题型（单选题、多选题、判断题、简答题等） |
| `title` | String | 题目内容 |
| `question_item` | String | 选项（JSON 字符串，如 `{"A":"选项A","B":"选项B"}` ） |
| `answer` | String | 参考答案 |
| `score` | Double | 该题分值 |
| `create_time` | Timestamp | 创建时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 3.1 新增题库题目

**POST** `/api/exam_question_database/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject_name | String | 是 | 科目名称 |
| type | String | 是 | 题型（单选题、多选题、判断题、简答题） |
| title | String | 是 | 题目内容 |
| question_item | String | 否 | 选项（JSON 字符串） |
| answer | String | 是 | 参考答案 |
| score | Double | 否 | 分值，默认 1 |

Response：
```json
{ "result": 1 }
```

---

### 3.2 修改题库题目

**POST** `/api/exam_question_database/set`

Query 参数：`exam_question_id=<id>`

Request Body（JSON）：传入需要修改的字段即可

Response：
```json
{ "result": 1 }
```

---

### 3.3 删除题库题目

**GET / POST** `/api/exam_question_database/del`

Query 参数：`exam_question_id=<id>`

Response：
```json
{ "result": 1 }
```

---

### 3.4 查询单个题库题目

**GET** `/api/exam_question_database/get_obj`

Query 参数：`exam_question_id=<id>`

Response：
```json
{
  "result": {
    "obj": {
      "exam_question_id": 1,
      "subject_name": "数学",
      "type": "单选题",
      "title": "下列哪个是质数？",
      "question_item": "{\"A\":\"4\",\"B\":\"6\",\"C\":\"7\",\"D\":\"9\"}",
      "answer": "C",
      "score": 5,
      "create_time": "2024-06-01 10:00:00",
      "update_time": "2024-06-01 10:00:00"
    }
  }
}
```

---

### 3.5 查询题库题目列表

**GET** `/api/exam_question_database/get_list`

Query 参数：

| 参数 | 类型 | 说明 |
|------|------|------|
| page | Integer | 页码，默认 1 |
| limit | Integer | 每页条数，默认 10 |
| subject_name | String | 按科目名称过滤 |
| type | String | 按题型过滤 |
| sort | String | 排序字段，如 `create_time` |
| order | String | `asc` / `desc` |

Response：
```json
{
  "result": {
    "list": [
      {
        "exam_question_id": 1,
        "subject_name": "数学",
        "type": "单选题",
        "title": "下列哪个是质数？",
        "question_item": "{\"A\":\"4\",\"B\":\"6\",\"C\":\"7\",\"D\":\"9\"}",
        "answer": "C",
        "score": 5,
        "create_time": "2024-06-01 10:00:00",
        "update_time": "2024-06-01 10:00:00"
      }
    ],
    "count": 1
  }
}
```

---

### 3.6 统计题库题目数量

**GET** `/api/exam_question_database/count`

Query 参数：`subject_name=<name>` 或 `type=<type>`

Response：
```json
{ "result": [50] }
```

---

## 四、试卷题目管理 `/api/subject_exam_question`

### 使用场景
- **教师**：为试卷添加题目、调整题目顺序、设置题目分值
- **学生**：查看试卷包含的题目
- **系统**：生成试卷的题目列表

### 用户角色
- 教师（添加、修改、删除试卷题目）
- 学生（查看试卷题目）
- 管理员（管理所有试卷题目）

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `exam_question_id` | Integer | 主键 ID |
| `subject_name` | String | 科目名称 |
| `type` | String | 题型 |
| `title` | String | 题目内容 |
| `question_item` | String | 选项（JSON 字符串） |
| `answer` | String | 参考答案 |
| `score` | Double | 该题分值 |
| `question_order` | Integer | 题目在试卷中的顺序 |
| `exam_id` | Integer | 所属试卷 ID |
| `create_time` | Timestamp | 创建时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 4.1 为试卷添加题目

**POST** `/api/subject_exam_question/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject_name | String | 是 | 科目名称 |
| type | String | 是 | 题型 |
| title | String | 是 | 题目内容 |
| question_item | String | 否 | 选项（JSON 字符串） |
| answer | String | 是 | 参考答案 |
| score | Double | 否 | 分值 |
| question_order | Integer | 否 | 题目顺序 |
| exam_id | Integer | 是 | 所属试卷 ID |

Response：
```json
{ "result": 1 }
```

---

### 4.2 修改试卷题目

**POST** `/api/subject_exam_question/set`

Query 参数：`exam_question_id=<id>`

Request Body（JSON）：传入需要修改的字段即可

Response：
```json
{ "result": 1 }
```

---

### 4.3 删除试卷题目

**GET / POST** `/api/subject_exam_question/del`

Query 参数：`exam_question_id=<id>` 或 `exam_id=<id>`（删除某试卷的所有题目）

Response：
```json
{ "result": 1 }
```

---

### 4.4 查询单个试卷题目

**GET** `/api/subject_exam_question/get_obj`

Query 参数：`exam_question_id=<id>`

Response：
```json
{
  "result": {
    "obj": {
      "exam_question_id": 1,
      "subject_name": "数学",
      "type": "单选题",
      "title": "下列哪个是质数？",
      "question_item": "{\"A\":\"4\",\"B\":\"6\",\"C\":\"7\",\"D\":\"9\"}",
      "answer": "C",
      "score": 5,
      "question_order": 1,
      "exam_id": 1,
      "create_time": "2024-06-01 10:00:00",
      "update_time": "2024-06-01 10:00:00"
    }
  }
}
```

---

### 4.5 查询试卷题目列表

**GET** `/api/subject_exam_question/get_list`

Query 参数：

| 参数 | 类型 | 说明 |
|------|------|------|
| page | Integer | 页码，默认 1 |
| limit | Integer | 每页条数，默认 10 |
| exam_id | Integer | 按试卷 ID 过滤（必填或建议必传） |
| subject_name | String | 按科目名称过滤 |
| type | String | 按题型过滤 |
| sort | String | 排序字段，如 `question_order` |
| order | String | `asc` / `desc` |

Response：
```json
{
  "result": {
    "list": [
      {
        "exam_question_id": 1,
        "subject_name": "数学",
        "type": "单选题",
        "title": "下列哪个是质数？",
        "question_item": "{\"A\":\"4\",\"B\":\"6\",\"C\":\"7\",\"D\":\"9\"}",
        "answer": "C",
        "score": 5,
        "question_order": 1,
        "exam_id": 1,
        "create_time": "2024-06-01 10:00:00",
        "update_time": "2024-06-01 10:00:00"
      }
    ],
    "count": 10
  }
}
```

---

### 4.6 统计试卷题目数量

**GET** `/api/subject_exam_question/count`

Query 参数：`exam_id=<id>`

Response：
```json
{ "result": [10] }
```

---

## 五、典型业务流程

```
教师创建试卷流程：
1. POST /api/subject/add              ← 创建科目（如"数学"）
2. POST /api/subject_exam/add         ← 创建试卷
3. POST /api/exam_question_database/add  ← 添加题目到题库（可选）
4. POST /api/subject_exam_question/add   ← 为试卷添加题目

学生参加考试流程：
1. GET /api/subject/get_list          ← 查看科目列表
2. GET /api/subject_exam/get_list     ← 查看试卷列表
3. GET /api/subject_exam_question/get_list?exam_id=<id>  ← 查看试卷题目
4. POST /api/subject_user_answer/add  ← 提交答卷

教师管理题库流程：
1. GET /api/exam_question_database/get_list  ← 查看题库
2. POST /api/exam_question_database/add      ← 添加题目
3. POST /api/exam_question_database/set      ← 修改题目
4. GET /api/exam_question_database/del       ← 删除题目
```

---

## 六、前端对接注意事项

1. **科目选择**：在创建试卷时，需要先获取科目列表，让用户选择科目。

2. **题目选项解析**：`question_item` 字段是 JSON 字符串，前端需要 `JSON.parse()` 后再渲染。

3. **题目顺序**：`question_order` 字段用于排序，前端应按此字段升序显示题目。

4. **试卷总分计算**：试卷总分应该等于所有题目分值之和，可在前端动态计算或由后端返回。

5. **时间限制**：`open_start` 和 `open_end` 用于控制试卷的开放时间，前端应检查当前时间是否在范围内。

6. **多次答题**：`reuse_state` 为"是"时，学生可以多次参加同一试卷；为"否"时，只能参加一次。

7. **题型支持**：常见题型包括"单选题"、"多选题"、"判断题"、"简答题"，前端应根据题型渲染不同的答题界面。

8. **分页建议**：题目列表建议每页 10-20 条，试卷列表建议每页 10 条。

9. **Token 传递**：所有写操作（add / set / del）均需在 Header 中携带 `x-auth-token`，查询接口建议同样携带。

10. **错误处理**：当返回 `error` 字段时，前端应显示 `message` 中的错误信息给用户。

---

## 七、错误码说明

| 错误码 | 说明 |
|--------|------|
| 10000 | 用户未登录，请先在 Header 携带 `x-auth-token` |
| 30000 | 参数错误 / 业务校验失败 |
| 70000 | 目标记录不存在 |

---

## 八、相关文档

- [错题记录 API 文档](./错题记录API文档.md) - 学生答题记录和错题本功能
- [AI 客服功能使用指南](./AI_CHAT_README.md) - 智能客服接口
