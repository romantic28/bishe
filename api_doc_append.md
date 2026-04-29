/api/exam_question_database/get_list?subject_name=科目1&type=单选题&page=1&limit=20

# 按题目关键词搜索
GET /api/exam_question_database/get_list?title=三原色&page=1&limit=10
```

Response：
```json
{
  "result": {
    "list": [
      {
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
    ],
    "count": 1
  }
}
```

---

### 2.6 统计题目数量

**使用场景**：后台首页展示题库总题数，或按科目/题型统计题目数量。

**GET** `/api/exam_question_database/count`

Query 参数（可选）：

| 参数 | 说明 |
|------|------|
| subject_name | 按科目名称过滤统计 |
| type | 按题型过滤统计 |

Response：
```json
{ "result": 100 }
```

---

## 三、在线测试（试卷管理） `/api/subject_exam`

> 试卷是由题目组合而成的测试单元。教师可创建试卷并设置考试时间窗口，学生在有效期内参加考试并提交答案。

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `subject_exam_id` | Integer | 主键 ID（自增） |
| `subject_name` | String | 所属科目名称 |
| `name` | String | 试卷名称 |
| `score` | Double | 试卷总分 |
| `pass_score` | Double | 及格分数线 |
| `duration` | Integer | 考试时长（分钟） |
| `start_time` | Timestamp | 考试开始时间 |
| `end_time` | Timestamp | 考试结束时间 |
| `create_time` | Timestamp | 创建时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 3.1 新增试卷

**使用场景**：教师创建一张新试卷，设置名称、科目、时间窗口和分数线。

**POST** `/api/subject_exam/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject_name | String | 是 | 所属科目名称 |
| name | String | 是 | 试卷名称 |
| score | Double | 是 | 试卷总分 |
| pass_score | Double | 是 | 及格分数线 |
| duration | Integer | 是 | 考试时长（分钟） |
| start_time | String | 是 | 考试开始时间，格式 `yyyy-MM-dd HH:mm:ss` |
| end_time | String | 是 | 考试结束时间，格式 `yyyy-MM-dd HH:mm:ss` |

请求示例：
```json
{
  "subject_name": "科目1",
  "name": "期末考试",
  "score": 100,
  "pass_score": 60,
  "duration": 120,
  "start_time": "2026-06-01 09:00:00",
  "end_time": "2026-06-01 11:00:00"
}
```

Response：
```json
{ "result": 1 }
```

---

### 3.2 修改试卷

**使用场景**：教师对试卷信息（时间窗口、分数线等）进行调整。

**POST** `/api/subject_exam/set`

Query 参数：`subject_exam_id=<id>`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：传入需要修改的字段即可。

请求示例：
```
POST /api/subject_exam/set?subject_exam_id=1
Body: { "pass_score": 70, "duration": 90 }
```

Response：
```json
{ "result": 1 }
```

---

### 3.3 删除试卷

**使用场景**：删除未发布或已过期的试卷（同时应清理关联的 `subject_exam_question` 记录）。

**GET / POST** `/api/subject_exam/del`

Query 参数：`subject_exam_id=<id>`

Response：
```json
{ "result": 1 }
```

---

### 3.4 查询单张试卷详情

**使用场景**：学生进入考试页面前加载试卷基本信息；教师编辑试卷时回填表单。

**GET** `/api/subject_exam/get_obj`

Query 参数（任选其一或组合）：

| 参数 | 说明 |
|------|------|
| subject_exam_id | 按主键精确查询 |
| subject_name | 按科目名称查询 |
| name | 按试卷名称查询 |

请求示例：
```
GET /api/subject_exam/get_obj?subject_exam_id=1
```

Response：
```json
{
  "result": {
    "obj": {
      "subject_exam_id": 1,
      "subject_name": "科目1",
      "name": "期末考试",
      "score": 100.0,
      "pass_score": 60.0,
      "duration": 120,
      "start_time": "2026-06-01 09:00:00",
      "end_time": "2026-06-01 11:00:00",
      "create_time": "2026-02-13 14:08:35",
      "update_time": "2026-02-13 14:08:35"
    }
  }
}
```

---

### 3.5 查询试卷列表（分页）

**使用场景**：学生首页展示可参加的考试列表；教师后台管理所有试卷。

**GET** `/api/subject_exam/get_list`

Query 参数：

| 参数 | 类型 | 说明 |
|------|------|------|
| page | Integer | 页码，默认 1 |
| limit | Integer | 每页条数，默认 10 |
| subject_name | String | 按科目名称过滤 |
| name | String | 按试卷名称模糊搜索 |
| sort | String | 排序字段，如 `create_time` |
| order | String | `asc` / `desc` |

请求示例：
```
GET /api/subject_exam/get_list?page=1&limit=10
GET /api/subject_exam/get_list?subject_name=科目1&page=1&limit=10
```

Response：
```json
{
  "result": {
    "list": [
      {
        "subject_exam_id": 1,
        "subject_name": "科目1",
        "name": "期末考试",
        "score": 100.0,
        "pass_score": 60.0,
        "duration": 120,
        "start_time": "2026-06-01 09:00:00",
        "end_time": "2026-06-01 11:00:00",
        "create_time": "2026-02-13 14:08:35"
      }
    ],
    "count": 1
  }
}
```

---

### 3.6 统计试卷数量

**使用场景**：后台首页统计试卷总数。

**GET** `/api/subject_exam/count`

Response：
```json
{ "result": 3 }
```

---

## 四、试卷题目 `/api/subject_exam_question`

> 试卷题目表记录试卷与题库题目的关联关系，同时存储学生的答题记录和得分情况。

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `subject_exam_question_id` | Integer | 主键 ID（自增） |
| `subject_exam_id` | Integer | 所属试卷 ID |
| `exam_question_id` | Integer | 关联题库题目 ID |
| `subject_name` | String | 所属科目名称 |
| `type` | String | 题目类型（冗余字段） |
| `title` | String | 题目内容（冗余字段） |
| `question_item` | String | 选项内容（冗余字段） |
| `answer` | String | 参考答案（冗余字段） |
| `score` | Double | 该题分值（冗余字段） |
| `user_answer` | String | 学生提交的答案 |
| `user_score` | Double | 该题实际得分 |
| `create_time` | Timestamp | 创建时间 |
| `update_time` | Timestamp | 更新时间 |

---

### 4.1 向试卷添加题目

**使用场景**：教师组卷时从题库中选取题目添加到试卷。

**POST** `/api/subject_exam_question/add`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject_exam_id | Integer | 是 | 所属试卷 ID |
| exam_question_id | Integer | 是 | 关联题库题目 ID |
| subject_name | String | 是 | 所属科目名称 |
| type | String | 是 | 题目类型 |
| title | String | 是 | 题目内容 |
| question_item | String | 否 | 选项内容 |
| answer | String | 是 | 参考答案 |
| score | Double | 是 | 该题分值 |

请求示例：
```json
{
  "subject_exam_id": 1,
  "exam_question_id": 3,
  "subject_name": "科目1",
  "type": "单选题",
  "title": "以下哪种颜色不属于三原色？",
  "question_item": "A. 红色\nB. 绿色\nC. 紫色\nD. 蓝色",
  "answer": "C. 紫色",
  "score": 10
}
```

Response：
```json
{ "result": 1 }
```

---

### 4.2 修改试卷题目（提交答案 / 评分）

**使用场景**：
- 学生提交答案时写入 `user_answer`；
- 系统自动评分后回写 `user_score`；
- 教师对主观题手动打分。

**POST** `/api/subject_exam_question/set`

Query 参数：`subject_exam_question_id=<id>`

Request Header：`x-auth-token: <token>`

请求示例（学生提交答案）：
```
POST /api/subject_exam_question/set?subject_exam_question_id=5
Body: { "user_answer": "C. 紫色", "user_score": 10 }
```

Response：
```json
{ "result": 1 }
```

---

### 4.3 删除试卷题目

**使用场景**：教师从试卷中移除某道题目。

**GET / POST** `/api/subject_exam_question/del`

Query 参数：`subject_exam_question_id=<id>`

Response：
```json
{ "result": 1 }
```

---

### 4.4 查询单道试卷题目详情

**使用场景**：答题页面加载某道题目的详细信息及学生已作答内容。

**GET** `/api/subject_exam_question/get_obj`

Query 参数（任选其一或组合）：

| 参数 | 说明 |
|------|------|
| subject_exam_question_id | 按主键精确查询 |
| subject_exam_id | 按试卷 ID 查询 |
| exam_question_id | 按题库题目 ID 查询 |

请求示例：
```
GET /api/subject_exam_question/get_obj?subject_exam_question_id=5
```

Response：
```json
{
  "result": {
    "obj": {
      "subject_exam_question_id": 5,
      "subject_exam_id": 1,
      "exam_question_id": 3,
      "subject_name": "科目1",
      "type": "单选题",
      "title": "以下哪种颜色不属于三原色？",
      "question_item": "A. 红色\nB. 绿色\nC. 紫色\nD. 蓝色",
      "answer": "C. 紫色",
      "score": 10.0,
      "user_answer": "C. 紫色",
      "user_score": 10.0,
      "create_time": "2026-02-13 14:08:35",
      "update_time": "2026-02-13 14:08:35"
    }
  }
}
```

---

### 4.5 查询试卷题目列表（分页）

**使用场景**：
- 学生答题页面按试卷 ID 加载全部题目；
- 教师查看某张试卷的题目列表；
- 阅卷系统汇总每道题的得分。

**GET** `/api/subject_exam_question/get_list`

Query 参数：

| 参数 | 类型 | 说明 |
|------|------|------|
| page | Integer | 页码，默认 1 |
| limit | Integer | 每页条数，默认 10 |
| subject_exam_id | Integer | 按试卷 ID 过滤（最常用） |
| exam_question_id | Integer | 按题库题目 ID 过滤 |
| subject_name | String | 按科目名称过滤 |
| type | String | 按题型过滤 |
| sort | String | 排序字段 |
| order | String | `asc` / `desc` |

典型调用示例：
```
# 加载某张试卷的所有题目
GET /api/subject_exam_question/get_list?subject_exam_id=1&page=1&limit=100

# 查看某道题在各试卷中的使用情况
GET /api/subject_exam_question/get_list?exam_question_id=3&page=1&limit=10
```

Response：
```json
{
  "result": {
    "list": [
      {
        "subject_exam_question_id": 5,
        "subject_exam_id": 1,
        "exam_question_id": 3,
        "subject_name": "科目1",
        "type": "单选题",
        "title": "以下哪种颜色不属于三原色？",
        "question_item": "A. 红色\nB. 绿色\nC. 紫色\nD. 蓝色",
        "answer": "C. 紫色",
        "score": 10.0,
        "user_answer": "C. 紫色",
        "user_score": 10.0,
        "create_time": "2026-02-13 14:08:35"
      }
    ],
    "count": 10
  }
}
```

---

### 4.6 统计试卷题目数量

**使用场景**：统计某张试卷共包含多少道题目。

**GET** `/api/subject_exam_question/count`

Query 参数（可选）：

| 参数 | 说明 |
|------|------|
| subject_exam_id | 按试卷 ID 过滤统计 |

Response：
```json
{ "result": 10 }
```

---

## 五、典型业务流程示例

### 流程一：教师创建试卷并组卷

```
1. POST /api/subject_exam/add
   → 创建试卷，获得 subject_exam_id

2. GET  /api/exam_question_database/get_list?subject_name=科目1&type=单选题
   → 