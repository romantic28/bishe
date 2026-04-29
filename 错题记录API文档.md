# 错题记录相关 API 接口文档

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

错题记录功能涉及两张核心表：

| 表名 | 资源路径 | 说明 |
|------|----------|------|
| `subject_user_answer` | `/api/subject_user_answer` | 用户答题记录（完整答卷） |
| `user_answer_wrong` | `/api/user_answer_wrong` | 错题记录（答错的单题） |

---

## 一、用户答题记录 `/api/subject_user_answer`

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `user_answer_id` | Integer | 主键 ID |
| `user_id` | Integer | 答题用户 ID |
| `exam_id` | Integer | 所属试卷 ID |
| `score_state` | Integer | 评分状态（0=未评分，1=已评分） |
| `score` | Double | 总分 |
| `answers` | String | 用户提交的全部答案（JSON 字符串） |
| `score_detail` | String | 评分详情（JSON 字符串） |
| `nickname` | String | 提交人昵称 |
| `objective_score` | Double | 客观题得分 |
| `subjective_score` | Double | 主观题得分 |
| `comment_desc` | String | 教师评语 |
| `create_time` | Timestamp | 提交时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 1.1 提交答卷

**POST** `/api/subject_user_answer/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| user_id | Integer | 是 | 用户 ID |
| exam_id | Integer | 是 | 试卷 ID |
| answers | String | 是 | 答案（JSON 字符串，键为题目编号，值为答案内容） |
| nickname | String | 否 | 提交人昵称 |
| score | Double | 否 | 得分（后端评分赋值） |
| score_state | Integer | 否 | 评分状态，默认 0 |
| objective_score | Double | 否 | 客观题得分 |
| subjective_score | Double | 否 | 主观题得分 |

Response：
```json
{ "result": 1 }
```

---

### 1.2 修改答题记录（教师评分 / 写评语）

**POST** `/api/subject_user_answer/set`

Query 参数：`user_answer_id=<id>`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| score | Double | 评定总分 |
| score_state | Integer | 改为 1（已评分） |
| score_detail | String | 评分详情 |
| subjective_score | Double | 主观题得分 |
| comment_desc | String | 教师评语 |

Response：
```json
{ "result": 1 }
```

---

### 1.3 删除答题记录

**GET / POST** `/api/subject_user_answer/del`

Query 参数：`user_answer_id=<id>`

Response：
```json
{ "result": 1 }
```

---

### 1.4 查询单条答题记录

**GET** `/api/subject_user_answer/get_obj`

Query 参数（任选其一或组合）：

| 参数 | 说明 |
|------|------|
| user_answer_id | 主键精确查询 |
| user_id | 按用户过滤 |
| exam_id | 按试卷过滤 |

Response：
```json
{
  "result": {
    "obj": {
      "user_answer_id": 1,
      "user_id": 10,
      "exam_id": 3,
      "score": 85.0,
      "score_state": 1,
      "answers": "{\"1\":\"A\",\"2\":\"B\"}",
      "score_detail": "...",
      "nickname": "张三",
      "objective_score": 70.0,
      "subjective_score": 15.0,
      "comment_desc": "完成较好",
      "create_time": "2024-06-01 10:00:00",
      "update_time": "2024-06-01 12:00:00"
    }
  }
}
```

---

### 1.5 查询答题记录列表（分页）

**GET** `/api/subject_user_answer/get_list`

Query 参数：

| 参数 | 类型 | 说明 |
|------|------|------|
| page | Integer | 页码，默认 1 |
| limit | Integer | 每页条数，默认 10 |
| user_id | Integer | 按用户过滤 |
| exam_id | Integer | 按试卷过滤 |
| score_state | Integer | 按评分状态过滤（0=未评 / 1=已评） |
| sort | String | 排序字段，如 `create_time` |
| order | String | `asc` / `desc` |

Response：
```json
{
  "result": {
    "list": [ ...答题记录数组... ],
    "count": 25
  }
}
```

---

### 1.6 统计答题数量

**GET** `/api/subject_user_answer/count`

Query 参数：`user_id=<id>` 或 `exam_id=<id>`

Response：
```json
{ "result": 12 }
```

---

### 1.7 求平均分

**GET** `/api/subject_user_answer/avg`

Query 参数：`exam_id=<id>`（按试卷统计所有学生平均分）

Response：
```json
{ "result": 78.5 }
```

---

### 1.8 导出答题记录 Excel

**GET** `/api/subject_user_answer/export_db`

支持与 `get_list` 相同的过滤参数，响应为 Excel 文件流。

---

## 二、错题记录 `/api/user_answer_wrong`

> 学生答题结束后，系统将答错的题目逐条写入此表，每条记录对应一道错题。

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `user_answer_id` | Integer | 主键 ID |
| `user_id` | Integer | 答题用户 ID |
| `exam_id` | Integer | 所属试卷 ID |
| `subject_name` | String | 所属科目名称 |
| `type` | String | 题目类型（单选 / 多选 / 判断 / 简答等） |
| `title` | String | 题目内容 |
| `question_item` | String | 选项内容（JSON 字符串） |
| `answer` | String | 参考答案（正确答案） |
| `answers` | String | 用户提交的错误答案 |
| `score` | Double | 该题分值 |
| `score_state` | Integer | 评分状态（0=未评，1=已评） |
| `score_detail` | String | 评分详情 |
| `nickname` | String | 提交人昵称 |
| `objective_score` | Double | 客观题得分 |
| `subjective_score` | Double | 主观题得分 |
| `create_time` | Timestamp | 记录创建时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 2.1 新增错题记录

**POST** `/api/user_answer_wrong/add`

> 通常由系统在答题评分后自动写入；前端必要时也可手动调用。

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| user_id | Integer | 是 | 用户 ID |
| exam_id | Integer | 是 | 试卷 ID |
| subject_name | String | 否 | 科目名称 |
| type | String | 否 | 题型（单选 / 多选 / 判断 / 简答） |
| title | String | 是 | 题目内容 |
| question_item | String | 否 | 选项（JSON 字符串） |
| answer | String | 是 | 正确答案 |
| answers | String | 是 | 用户的错误答案 |
| score | Double | 否 | 该题分值 |
| score_state | Integer | 否 | 评分状态，默认 0 |
| nickname | String | 否 | 提交人昵称 |
| objective_score | Double | 否 | 客观题得分 |
| subjective_score | Double | 否 | 主观题得分 |

Response：
```json
{ "result": 1 }
```

---

### 2.2 修改错题记录（更新评分状态等）

**POST** `/api/user_answer_wrong/set`

Query 参数：`user_answer_id=<id>`

Request Body（JSON）：传入需要修改的字段即可。

Response：
```json
{ "result": 1 }
```

---

### 2.3 删除错题记录

**GET / POST** `/api/user_answer_wrong/del`

Query 参数：

| 参数 | 说明 |
|------|------|
| user_answer_id | 按主键删除单条 |
| user_id + exam_id | 组合条件批量删除某用户某场考试的全部错题 |

示例：
```
DELETE /api/user_answer_wrong/del?user_id=10&exam_id=3
```

Response：
```json
{ "result": 1 }
```

---

### 2.4 查询单条错题详情

**GET** `/api/user_answer_wrong/get_obj`

Query 参数：`user_answer_id=<id>`

Response：
```json
{
  "result": {
    "obj": {
      "user_answer_id": 5,
      "user_id": 10,
      "exam_id": 3,
      "subject_name": "数学",
      "type": "单选题",
      "title": "下列哪个是质数？",
      "question_item": "{\"A\":\"4\",\"B\":\"6\",\"C\":\"7\",\"D\":\"9\"}",
      "answer": "C",
      "answers": "A",
      "score": 5.0,
      "score_state": 1,
      "nickname": "张三",
      "create_time": "2024-06-01 10:05:00"
    }
  }
}
```

---

### 2.5 查询错题记录列表（分页）— 核心接口

**GET** `/api/user_answer_wrong/get_list`

Query 参数：

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| page | Integer | 否 | 页码，默认 1 |
| limit | Integer | 否 | 每页条数，默认 10 |
| user_id | Integer | 建议必传 | 查询某学生的错题本 |
| exam_id | Integer | 否 | 按试卷过滤，查某场考试的错题 |
| subject_name | String | 否 | 按科目名称过滤 |
| type | String | 否 | 按题型过滤（单选 / 多选 / 判断 / 简答） |
| sort | String | 否 | 排序字段，如 `create_time` |
| order | String | 否 | `asc` / `desc` |

典型调用示例：

```
# 查某学生所有错题（分页）
GET /api/user_answer_wrong/get_list?user_id=10&page=1&limit=10

# 查某学生某次考试的错题
GET /api/user_answer_wrong/get_list?user_id=10&exam_id=3

# 查某学生某科目的错题
GET /api/user_answer_wrong/get_list?user_id=10&subject_name=数学

# 按题型筛选
GET /api/user_answer_wrong/get_list?user_id=10&type=单选题

# 教师查看某场考试所有学生错题
GET /api/user_answer_wrong/get_list?exam_id=3&page=1&limit=20
```

Response：
```json
{
  "result": {
    "list": [
      {
        "user_answer_id": 5,
        "user_id": 10,
        "exam_id": 3,
        "subject_name": "数学",
        "type": "单选题",
        "title": "下列哪个是质数？",
        "question_item": "{\"A\":\"4\",\"B\":\"6\",\"C\":\"7\",\"D\":\"9\"}",
        "answer": "C",
        "answers": "A",
        "score": 5.0,
        "score_state": 1,
        "nickname": "张三",
        "create_time": "2024-06-01 10:05:00"
      }
    ],
    "count": 23
  }
}
```

---

### 2.6 统计错题数量

**GET** `/api/user_answer_wrong/count`

Query 参数：`user_id=<id>`（可追加 `exam_id`、`subject_name` 进一步过滤）

示例：
```
# 统计某学生总错题数
GET /api/user_answer_wrong/count?user_id=10

# 统计某学生某科目错题数
GET /api/user_answer_wrong/count?user_id=10&subject_name=数学
```

Response：
```json
{ "result": 23 }
```

---

### 2.7 分组统计（按科目 / 题型）

**GET** `/api/user_answer_wrong/list_group`

Query 参数：`user_id=<id>`（可配合 `group_by` 字段）

> 可用于前端生成"按科目分布"的错题统计图表。

Response：
```json
{
  "result": {
    "list": [
      { "subject_name": "数学", "count": 12 },
      { "subject_name": "英语", "count": 8 }
    ]
  }
}
```

---

### 2.8 柱状图分组数据

**GET** `/api/user_answer_wrong/bar_group`

Query 参数：`user_id=<id>`（可按 `subject_name` 或 `type` 分组）

> 可用于错题分析统计图表展示。

---

### 2.9 导出错题记录 Excel

**GET** `/api/user_answer_wrong/export_db`

支持与 `get_list` 相同的过滤参数，响应为 Excel 文件流。

---

## 三、典型业务流程

```
学生参加考试
      │
      ▼
POST /api/subject_user_answer/add        ← 提交整张答卷
      │
      ▼（后端自动评分，将错题逐条写入）
POST /api/user_answer_wrong/add          ← 系统写入每道错题记录
      │
      ├─ 学生查看错题本
      │   GET /api/user_answer_wrong/get_list?user_id=<id>
      │
      ├─ 按科目 / 试卷筛选错题
      │   GET /api/user_answer_wrong/get_list?user_id=<id>&subject_name=数学
      │
      ├─ 错题数量统计（用于图表）
      │   GET /api/user_answer_wrong/count?user_id=<id>
      │   GET /api/user_answer_wrong/bar_group?user_id=<id>
      │
      └─ 教师查看某场考试所有学生错题
          GET /api/user_answer_wrong/get_list?exam_id=<id>
```

---

## 四、错误码说明

| 错误码 | 说明 |
|--------|------|
| 10000 | 用户未登录，请先在 Header 携带 `x-auth-token` |
| 30000 | 参数错误 / 业务校验失败 |
| 70000 | 目标记录不存在 |

---

## 五、前端对接注意事项

1. **user_id 获取**：从登录态接口 `GET /user/state` 的响应中获取当前用户 ID，查询错题本时必须传入。
2. **答案字段解析**：`question_item`（选项）、`answers`（用户答案）、`answer`（正确答案）均为 JSON 字符串，前端需 `JSON.parse()` 后再渲染。
3. **答案对比展示**：`answer` 是正确答案，`answers` 是学生提交的错误答案，两者对比高亮展示给学生，便于复习。
4. **评分状态**：`score_state` 为 `0` 表示未评分（主观题待老师批改），为 `1` 表示已评分，前端可据此显示不同状态标签。
5. **分页建议**：错题本列表建议默认每页 `10` 条，支持下拉加载更多。
6. **图表数据**：使用 `/count` + `/bar_group` 接口配合图表库（如 ECharts）生成错题分布饼图/柱状图。
7. **Token 传递**：所有写操作（add / set / del）均需在 Header 中携带 `x-auth-token`，查询接口（get_list / get_obj / count）建议同样携带。
