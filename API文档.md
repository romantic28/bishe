# 学生自主学习平台 — 后端 API 文档

> **Base URL**：`http://localhost:5003`
>
> 所有请求通过 Spring Cloud Gateway 转发：
> - `/api/**` → `app-project` 服务（端口 5000）
> - `/user/**`、`/user_group/**` → `app-user` 服务（端口 5001）
>
> **认证方式**：登录后获得 `token`，后续需鉴权的接口在请求头中携带：
> ```
> x-auth-token: <token>
> ```

---

## 通用说明

### 通用响应格式

**成功**
```json
{ "result": <数据对象 | 列表 | 数字> }
```

**分页列表成功**
```json
{
  "result": {
    "list": [...],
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

### 通用查询参数（GET 类接口）

| 参数 | 说明 |
|------|------|
| `page` | 页码，默认 1 |
| `limit` | 每页条数，默认 10 |
| `sort` | 排序字段 |
| `order` | 排序方式：`asc` / `desc` |
| 任意字段名 | 等值过滤条件 |

### 所有资源通用 CRUD 接口

绝大多数资源均继承 `BaseController`，提供以下标准接口：

| 方法 | 路径 | 说明 |
|------|------|------|
| POST | `/{resource}/add` | 新增 |
| POST | `/{resource}/set` | 修改（Query 传条件，Body 传更新字段） |
| GET/POST | `/{resource}/del` | 删除（Query 传条件） |
| GET | `/{resource}/get_obj` | 查询单条 |
| GET | `/{resource}/get_list` | 分页查询列表 |
| GET | `/{resource}/list_group` | 分组聚合列表 |
| GET | `/{resource}/count` | 统计数量 |
| GET | `/{resource}/sum` | 求和 |
| GET | `/{resource}/avg` | 求平均值 |
| GET | `/{resource}/bar_group` | 柱状图分组数据 |
| POST | `/{resource}/upload` | 上传文件（`multipart/form-data`，字段名 `file`），返回 `{"url":"/api/upload/xxx"}` |
| POST | `/{resource}/import_db` | 导入 Excel |
| GET | `/{resource}/export_db` | 导出 Excel（响应为文件流） |

---

## 一、用户账户模块 `/user`

> 路由至 `app-user` 服务

### 1.1 注册

**POST** `/user/register`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| username | String | 是 | 用户名（唯一） |
| password | String | 是 | 密码 |
| nickname | String | 否 | 昵称 |
| phone | String | 否 | 手机号 |
| email | String | 否 | 邮箱 |
| avatar | String | 否 | 头像地址 |
| user_group | String | 否 | 用户组名称 |

Response：
```json
{ "result": 1 }
```

错误码：`30000` 用户已存在

---

### 1.2 登录

**POST** `/user/login`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| username | String | 用户名（三选一） |
| email | String | 邮箱（三选一） |
| phone | String | 手机号（三选一） |
| password | String | 密码（必填） |

Response：
```json
{
  "result": {
    "obj": {
      "userId": 1,
      "username": "zhangsan",
      "nickname": "张三",
      "phone": "138xxxx",
      "email": "xx@xx.com",
      "avatar": "/api/upload/avatar.jpg",
      "userGroup": "学生",
      "state": 1,
      "loginTime": "2024-01-01 10:00:00",
      "token": "abcdef1234567890"
    }
  }
}
```

错误码：
- `30000` 账号或密码不能为空 / 用户不存在 / 账号或密码不正确 / 用户组不存在 / 该用户审核未通过 / 用户非可用状态

---

### 1.3 获取当前登录态

**GET** `/user/state`

Request Header：`x-auth-token: <token>`

Response：
```json
{
  "result": {
    "obj": {
      "userId": 1,
      "username": "zhangsan",
      "token": "abcdef1234567890"
    }
  }
}
```

错误码：`10000` 用户未登录

---

### 1.4 退出登录

**GET** `/user/quit`

Request Header：`x-auth-token: <token>`

Response：`{ "result": "退出登录成功！" }`

---

### 1.5 修改密码

**POST** `/user/change_password`

Request Header：`x-auth-token: <token>`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| o_password | String | 是 | 旧密码 |
| password | String | 是 | 新密码 |

Response：`{ "result": 1 }`

错误码：`10000` 密码修改失败

---

### 1.6 找回密码

**POST** `/user/forget_password`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| username | String | 是 | 用户名 |
| code | String | 是 | 验证码 |
| password | String | 是 | 新密码 |

Response：`{ "result": 1 }`

错误码：`30000` 参数不能为空；`70000` 用户不存在

---

### 1.7 新增用户（管理员）

**POST** `/user/add`  Body 同注册字段

### 1.8 修改用户

**POST** `/user/set`  Query: `user_id=<id>`，Body 传需修改的字段

### 1.9 删除用户

**GET/POST** `/user/del`  Query: `user_id=<id>`

### 1.10 查询用户列表

**GET** `/user/get_list`  支持通用查询参数过滤

### 1.11 查询单个用户

**GET** `/user/get_obj`  Query: `user_id=<id>` 或 `username=<username>`

---

## 二、用户组模块 `/user_group`

> 路由至 `app-user` 服务，继承通用 CRUD，无额外接口。

**字段说明：**

| 字段 | 类型 | 说明 |
|------|------|------|
| user_group_id | Integer | 主键 |
| name | String | 用户组名称（如：学生、教师、管理员） |
| source_table | String | 对应的审核信息表名 |
| role_id | Integer | 角色ID |

---

## 三、学生用户 `/student_users`

> 路径前缀 `/api`，路由至 `app-project`

### 3.1 新增学生用户

**POST** `/api/student_users/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| student_name | String | 否 | 学生姓名 |
| student_number | String | 是 | 学生学号（唯一） |
| student_mobile_phone | String | 是 | 学生手机（唯一） |
| user_id | Integer | 否 | 关联用户ID |
| create_by | Integer | 否 | 创建人ID |

错误码：`30000` 学生学号/学生手机 不能重复

### 3.2 修改学生用户

**POST** `/api/student_users/set`  Query: `student_users_id=<id>`，Body 同新增字段

### 3.3 根据 user_id 查询学生详情

**GET** `/api/student_users/get_user_by_id?userId=<userId>`

Response：
```json
{
  "user": { "userId": 10, "username": "zhangsan", ... },
  "student_users": {
    "student_users_id": 1,
    "student_name": "张三",
    "student_number": "20210001",
    "student_mobile_phone": "138xxxx",
    "userId": 10,
    "create_time": "2024-01-01 10:00:00"
  }
}
```

### 3.4 通用 CRUD

`/api/student_users/{del|get_obj|get_list|count|...}`

---

## 四、教师用户 `/teacher_user`

### 4.1 新增教师用户

**POST** `/api/teacher_user/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| teachers_name | String | 否 | 教师姓名 |
| teachers_work_number | String | 是 | 教师工号（唯一） |
| teachers_mobile_phone | String | 是 | 教师手机（唯一） |
| teacher_qualification | String | 否 | 教师资质 |
| examine_state | String | 否 | 审核状态（未审核/已通过/未通过） |
| user_id | Integer | 否 | 关联用户ID |
| create_by | Integer | 否 | 创建人ID |

错误码：`30000` 教师工号/教师手机 不能重复

### 4.2 修改教师用户

**POST** `/api/teacher_user/set`  Query: `teacher_user_id=<id>`，Body 同新增字段

### 4.3 修改审核状态

**GET** `/api/teacher_user/update_examine_state?id=<id>&newState=<state>`

`newState` 取值：`未审核` / `已通过` / `未通过`

Response：`"审核成功"` 或 `"审核失败：记录不存在"`

### 4.4 根据 user_id 查询教师详情

**GET** `/api/teacher_user/get_user_by_id?userId=<userId>`

Response：
```json
{
  "user": { "userId": 5, "username": "liteacher", ... },
  "teacher_user": {
    "teacher_user_id": 1,
    "teachers_name": "李老师",
    "teachers_work_number": "T001",
    "teachers_mobile_phone": "139xxxx",
    "teacher_qualification": "教授",
    "examine_state": "已通过",
    "userId": 5
  }
}
```

### 4.5 通用 CRUD

`/api/teacher_user/{del|get_obj|get_list|count|...}`

---

## 五、课程分类 `/course_class_nameification`

### 5.1 新增课程分类

**POST** `/api/course_class_nameification/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| course_category | String | 是 | 课程类别名称 |
| create_by | Integer | 否 | 创建人ID |

### 5.2 修改课程分类

**POST** `/api/course_class_nameification/set`  Query: `course_class_nameification_id=<id>`

### 5.3 通用 CRUD

`/api/course_class_nameification/{del|get_obj|get_list|count|...}`

---

## 六、课程信息 `/course_information`

### 6.1 新增课程

**POST** `/api/course_information/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| course_number | String | 是 | 课程编号（唯一） |
| course_name | String | 是 | 课程名称 |
| course_category | String | 否 | 课程类别 |
| teacher_user | Integer | 否 | 教师用户ID |
| teachers_name | String | 否 | 教师姓名 |
| class_name_time | String | 否 | 上课时间 |
| difficulty_level | String | 否 | 难度级别 |
| course_cover | String | 否 | 课程封面图片路径 |
| course_introduction | String | 否 | 课程简介 |
| course_specificss | String | 否 | 课程详情（富文本） |
| hits | Integer | 否 | 点击数 |
| praise_len | Integer | 否 | 点赞数 |
| collect_len | Integer | 否 | 收藏数 |
| comment_len | Integer | 否 | 评论数 |
| examine_state | String | 否 | 审核状态（未审核/已通过/未通过） |
| course_selection_information_limit_times | String | 否 | 选课限制次数 |
| create_by | Integer | 否 | 创建人ID |

错误码：`30000` 课程编号不能重复

### 6.2 修改课程

**POST** `/api/course_information/set`  Query: `course_information_id=<id>`

### 6.3 修改审核状态

**GET** `/api/course_information/update_examine_state?id=<id>&newState=<state>`

`newState` 取值：`未审核` / `已通过` / `未通过`

Response：`"审核成功"` 或 `"审核失败：记录不存在"`

### 6.4 智能推荐课程列表（基于用户行为）

**GET** `/api/course_information/get_hits_list`

| 参数 | 说明 |
|------|------|
| user_id | 当前用户ID（可选，传入则按用户收藏行为推荐，否则全局热门） |
| examine_state | 审核状态过滤（如 `已通过`） |

Response：
```json
{
  "result": {
    "list": [ ...课程对象数组... ],
    "count": 12
  }
}
```

> 算法逻辑：优先推荐与用户历史收藏最多的课程同类别的课程，按点击量降序；不足12条时按余弦相似度补充其他类别。

### 6.5 增加课程点击数

**POST** `/api/course_information/{courseId}/hits`

**功能**：每次用户点击课程时，将对应课程的 `hits` 字段 +1

**路径参数**：

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| courseId | Integer | 是 | 课程ID（`course_information_id`） |

**查询参数**：

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| userId | Integer | 否 | 用户ID（可选，用于记录用户点击行为） |

**使用示例**：

1. **不记录用户信息**（游客点击）
   ```
   POST /api/course_information/1/hits
   ```

2. **记录用户信息**（已登录用户点击）
   ```
   POST /api/course_information/1/hits?userId=123
   ```

**Request Body**：空

**Response**：
```json
{
  "result": {
    "code": 200,
    "message": "点击数已更新"
  }
}
```

**错误码**：
- `30000` 课程不存在
- `50000` 更新失败

**前端调用示例**（Vue 3）：
```javascript
import { incrementCourseHits } from '@/api/course'

// 不记录用户
await incrementCourseHits(courseId)

// 记录用户
await incrementCourseHits(courseId, userId)
```

**数据库操作**：
```sql
UPDATE course_information 
SET hits = hits + 1 
WHERE course_information_id = ?
```

**可选增强**：如需详细统计用户点击行为，可同时在 `hits` 表中记录：
```sql
INSERT INTO hits (user_id, source_table, source_field, source_id, create_time)
VALUES (?, 'course_information', 'course_information_id', ?, NOW())
```

---

### 6.6 通用 CRUD

`/api/course_information/{del|get_obj|get_list|count|sum|avg|bar_group|list_group}`

---

## 七、选课信息 `/course_selection_information`

### 7.1 新增选课

**POST** `/api/course_selection_information/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| course_number | String | 否 | 课程编号 |
| course_name | String | 否 | 课程名称 |
| course_category | String | 否 | 课程类别 |
| teacher_user | Integer | 否 | 教师用户ID |
| teachers_name | String | 否 | 教师姓名 |
| student_users | Integer | 否 | 学生用户ID |
| student_name | String | 否 | 学生姓名 |
| number_of_elective_courses | String | **是** | 选课人数（不能为空） |
| course_selection_description | String | 否 | 选课说明 |
| examine_state | String | 否 | 审核状态（未审核/已通过/未通过） |
| examine_reply | String | 否 | 审核回复 |
| lecture_record_limit_times | String | 否 | 授课记录限制次数 |
| teaching_resources_limit_times | String | 否 | 教学资源限制次数 |
| extra | String | 否 | 扩展字段 |
| source_table | String | 否 | 来源表 |
| source_id | Integer | 否 | 来源ID |
| source_user_id | Integer | 否 | 来源用户ID |
| create_by | Integer | 否 | 创建人ID |

### 7.2 修改选课

**POST** `/api/course_selection_information/set`  Query: `course_selection_information_id=<id>`

### 7.3 修改审核状态

**GET** `/api/course_selection_information/update_examine_state?id=<id>&newState=<state>`

`newState` 取值：`未审核` / `已通过` / `未通过`

### 7.4 通用 CRUD

`/api/course_selection_information/{del|get_obj|get_list|count|...}`

---

## 八、授课记录 `/lecture_record`

### 8.1 新增授课记录

**POST** `/api/lecture_record/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| course_number | String | 否 | 课程编号 |
| course_name | String | 否 | 课程名称 |
| course_category | String | 否 | 课程类别 |
| teacher_user | Integer | 否 | 教师用户ID |
| teachers_name | String | 否 | 教师姓名 |
| student_users | Integer | 否 | 学生用户ID |
| student_name | String | 否 | 学生姓名 |
| lecture_title | String | 否 | 授课标题 |
| lecture_time | String | 否 | 授课时间（格式：`yyyy-MM-dd HH:mm:ss`） |
| teaching_content | String | 否 | 教学内容 |
| lecture_documents | String | 否 | 授课文档路径 |
| learning_behavior_limit_times | String | 否 | 学习行为限制次数 |
| student_evaluation_limit_times | String | 否 | 学生评价限制次数 |
| course_work_limit_times | String | 否 | 课程作业限制次数 |
| extra | String | 否 | 扩展字段 |
| source_table | String | 否 | 来源表 |
| source_id | Integer | 否 | 来源ID |
| source_user_id | Integer | 否 | 来源用户ID |
| create_by | Integer | 否 | 创建人ID |

### 8.2 修改授课记录

**POST** `/api/lecture_record/set`  Query: `lecture_record_id=<id>`

### 8.3 通用 CRUD

`/api/lecture_record/{del|get_obj|get_list|count|...}`

---

## 九、教学资源 `/teaching_resources`

### 9.1 新增教学资源

**POST** `/api/teaching_resources/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| course_number | String | 否 | 课程编号 |
| course_name | String | 否 | 课程名称 |
| course_category | String | 否 | 课程类别 |
| teacher_user | Integer | 否 | 教师用户ID |
| teachers_name | String | 否 | 教师姓名 |
| student_users | Integer | 否 | 学生用户ID |
| student_name | String | 否 | 学生姓名 |
| resource_title | String | 否 | 资源标题 |
| resource_category | String | 否 | 资源类别 |
| resource_content | String | 否 | 资源内容（富文本） |
| resource_file | String | 否 | 资源文件路径 |
| extra | String | 否 | 扩展字段 |
| source_table | String | 否 | 来源表 |
| source_id | Integer | 否 | 来源ID |
| source_user_id | Integer | 否 | 来源用户ID |
| create_by | Integer | 否 | 创建人ID |

### 9.2 修改教学资源

**POST** `/api/teaching_resources/set`  Query: `teaching_resources_id=<id>`

### 9.3 通用 CRUD

`/api/teaching_resources/{del|get_obj|get_list|count|...}`

---

## 十、课程作业 `/course_work`

### 10.1 新增课程作业

**POST** `/api/course_work/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| course_number | String | 否 | 课程编号 |
| course_name | String | 否 | 课程名称 |
| course_category | String | 否 | 课程类别 |
| teacher_user | Integer | 否 | 教师用户ID |
| teachers_name | String | 否 | 教师姓名 |
| student_users | Integer | 否 | 学生用户ID |
| student_name | String | 否 | 学生姓名 |
| arrangement_no | String | 否 | 作业编号 |
| job_title | String | 否 | 作业标题 |
| deadline_for_submission | String | 否 | 提交截止时间 |
| job_requirements | String | 否 | 作业要求 |
| scoring_criteria | String | 否 | 评分标准 |
| job_submission_rate | Double | 否 | 提交率（0~1） |
| student_homework_limit_times | String | 否 | 学生作业限制次数 |
| extra | String | 否 | 扩展字段 |
| source_table | String | 否 | 来源表 |
| source_id | Integer | 否 | 来源ID |
| source_user_id | Integer | 否 | 来源用户ID |
| create_by | Integer | 否 | 创建人ID |

### 10.2 修改课程作业

**POST** `/api/course_work/set`  Query: `course_work_id=<id>`

### 10.3 通用 CRUD

`/api/course_work/{del|get_obj|get_list|count|...}`

---

## 十一、学生作业 `/student_homework`

### 11.1 提交学生作业

**POST** `/api/student_homework/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| course_number | String | 否 | 课程编号 |
| course_name | String | 否 | 课程名称 |
| course_category | String | 否 | 课程类别 |
| teacher_user | Integer | 否 | 教师用户ID |
| teachers_name | String | 否 | 教师姓名 |
| student_users | Integer | 否 | 学生用户ID |
| student_name | String | 否 | 学生姓名 |
| arrangement_no | String | 否 | 对应作业编号 |
| job_title | String | 否 | 作业标题 |
| date_of_submission | String | 否 | 提交日期 |
| job_file | String | 否 | 作业文件路径 |
| teacher_rating | Double | 否 | 教师评分 |
| feedback_comments | String | 否 | 反馈评语 |
| extra | String | 否 | 扩展字段 |
| source_table | String | 否 | 来源表 |
| source_id | Integer | 否 | 来源ID |
| source_user_id | Integer | 否 | 来源用户ID |
| create_by | Integer | 否 | 创建人ID |

> 系统自动校验 `date_of_submission` 是否超过对应作业的 `deadline_for_submission`，超时则拒绝提交。

错误码：`30000` 已经超过提交作业的期限

### 11.2 修改学生作业（教师评分）

**POST** `/api/student_homework/set`  Query: `student_homework_id=<id>`

```json
{ "teacher_rating": 95.0, "feedback_comments": "完成质量高" }
```

### 11.3 通用 CRUD

`/api/student_homework/{del|get_obj|get_list|count|...}`

---

## 十二、学习行为 `/learning_behavior`

### 12.1 新增学习行为记录

**POST** `/api/learning_behavior/add`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| course_number | String | 课程编号 |
| course_name | String | 课程名称 |
| course_category | String | 课程类别 |
| teacher_user | Integer | 教师用户ID |
| teachers_name | String | 教师姓名 |
| student_users | Integer | 学生用户ID |
| student_name | String | 学生姓名 |
| study_date | String | 学习日期 |
| learning_duration | Double | 学习时长（分钟） |
| learning_period | String | 学习时段 |
| watch_progress | String | 观看进度 |
| learning_days | Double | 累计学习天数 |
| study_habit | String | 学习习惯描述 |
| learn_to_punch_in | String | 学习打卡 |
| learning_report | String | 学习报告 |
| vuser_ideo_completion_rate | Double | 视频完成率（0~1） |
| extra | String | 扩展字段 |
| source_table | String | 来源表 |
| source_id | Integer | 来源ID |
| source_user_id | Integer | 来源用户ID |
| create_by | Integer | 创建人ID |

### 12.2 修改学习行为

**POST** `/api/learning_behavior/set`  Query: `learning_behavior_id=<id>`

### 12.3 通用 CRUD

`/api/learning_behavior/{del|get_obj|get_list|count|...}`

---

## 十三、学生评价 `/student_evaluation`

### 13.1 新增学生评价

**POST** `/api/student_evaluation/add`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| course_number | String | 课程编号 |
| course_name | String | 课程名称 |
| course_category | String | 课程类别 |
| teacher_user | Integer | 教师用户ID |
| teachers_name | String | 教师姓名 |
| student_users | Integer | 学生用户ID |
| student_name | String | 学生姓名 |
| lecture_title | String | 授课标题 |
| evaluation_grade | String | 评价等级（优/良/中/差） |
| evaluation_content | String | 评价内容 |
| extra | String | 扩展字段 |
| source_table | String | 来源表 |
| source_id | Integer | 来源ID |
| source_user_id | Integer | 来源用户ID |
| create_by | Integer | 创建人ID |

### 13.2 修改学生评价

**POST** `/api/student_evaluation/set`  Query: `student_evaluation_id=<id>`

### 13.3 通用 CRUD

`/api/student_evaluation/{del|get_obj|get_list|count|...}`

---

## 十四、学习进度 `/progress`

### 14.1 新增进度

**POST** `/api/progress/add`

Request Body（JSON）：传入进度相关字段（`source_id`、`user_id`、进度值等）。

### 14.2 通用 CRUD

`/api/progress/{set|del|get_obj|get_list|count|...}`

---

## 十五、考试科目 `/subject`

继承通用 CRUD，无额外接口。

`/api/subject/{add|set|del|get_obj|get_list|count|...}`

**字段说明：**

| 字段 | 类型 | 说明 |
|------|------|------|
| subject_id | Integer | 主键 |
| subject_name | String | 科目名称 |
| create_time | Timestamp | 创建时间 |

---

## 十六、试卷管理 `/subject_exam`

### 16.1 新增试卷

**POST** `/api/subject_exam/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject_name | String | **是** | 所属科目名称 |
| name | String | **是** | 试卷名称 |
| 其他字段 | - | 否 | 试卷相关配置 |

### 16.2 修改试卷

**POST** `/api/subject_exam/set`  Query: `exam_id=<id>`

### 16.3 删除试卷

**GET/POST** `/api/subject_exam/del`  Query: `exam_id=<id>`

### 16.4 获取试卷列表

**GET** `/api/subject_exam/get_list`  支持通用分页查询参数

---

## 十七、题库 `/subject_exam_question`

继承通用 CRUD，无额外接口。

`/api/subject_exam_question/{add|set|del|get_obj|get_list|count|...}`

---

## 十八、题目数据库 `/exam_question_database`

继承通用 CRUD，无额外接口。

`/api/exam_question_database/{add|set|del|get_obj|get_list|count|...}`

---

## 十九、用户答题记录 `/subject_user_answer`

继承通用 CRUD，无额外接口。

`/api/subject_user_answer/{add|set|del|get_obj|get_list|count|...}`

---

## 二十、错题记录 `/user_answer_wrong`

继承通用 CRUD，无额外接口。

`/api/user_answer_wrong/{add|set|del|get_obj|get_list|count|...}`

---

## 二十一、文章 `/article`

### 21.1 新增文章

**POST** `/api/article/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| title | String | **是** | 文章标题 |
| content | String | 否 | 文章内容（富文本） |
| type | String | 否 | 文章类型 |
| hits | Integer | 否 | 点击量 |
| praise_len | Integer | 否 | 点赞数 |
| collect_len | Integer | 否 | 收藏数 |
| comment_len | Integer | 否 | 评论数 |

### 21.2 修改 / 删除 / 查询

**POST** `/api/article/set`  Query: `article_id=<id>`

**GET/POST** `/api/article/del`  Query: `article_id=<id>`

**GET** `/api/article/get_list`

---

## 二十二、公告 `/notice`

### 22.1 新增公告

**POST** `/api/notice/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| title | String | **是** | 公告标题 |
| content | String | 否 | 公告内容 |
| picture | String | 否 | 配图路径 |

### 22.2 修改 / 删除 / 查询

**POST** `/api/notice/set`  Query: `notice_id=<id>`

**GET/POST** `/api/notice/del`  Query: `notice_id=<id>`

**GET** `/api/notice/get_list`

---

## 二十三、通知发布 `/releasing_notices`

### 23.1 新增通知

**POST** `/api/releasing_notices/add`

Request Body（JSON）：传入通知相关字段（标题、内容、接收者等）。

### 23.2 通用 CRUD

`/api/releasing_notices/{set|del|get_obj|get_list|count|...}`

---

## 二十四、通知记录 `/message_inform`

### 24.1 新增通知记录

**POST** `/api/message_inform/add`

Request Body（JSON）：传入通知记录相关字段。

### 24.2 通用 CRUD

`/api/message_inform/{set|del|get_obj|get_list|count|...}`

---

## 二十五、收藏 `/collect`

继承通用 CRUD，无额外接口。

**POST** `/api/collect/add`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| user_id | Integer | 收藏用户ID |
| source_table | String | 来源表名（如 `course_information`） |
| source_id | Integer | 来源记录ID |
| create_time | Timestamp | 收藏时间 |

`/api/collect/{del|get_obj|get_list|count|...}`

---

## 二十六、点赞 `/praise`

继承通用 CRUD，无额外接口。

**POST** `/api/praise/add`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| user_id | Integer | 点赞用户ID |
| source_table | String | 来源表名 |
| source_id | Integer | 来源记录ID |

`/api/praise/{del|get_obj|get_list|count|...}`

---

## 二十七、点击量 `/hits`

继承通用 CRUD，无额外接口。

`/api/hits/{add|del|get_obj|get_list|count|...}`

---

## 二十八、评论 `/comment`

继承通用 CRUD，无额外接口。

**POST** `/api/comment/add`

Request Body（JSON）：

| 字段 | 类型 | 说明 |
|------|------|------|
| user_id | Integer | 评论用户ID |
| source_table | String | 来源表名 |
| source_id | Integer | 来源记录ID |
| content | String | 评论内容 |
| reply_id | Integer | 回复的评论ID（可选） |

`/api/comment/{set|del|get_obj|get_list|count|...}`

---

## 二十九、轮播图 `/slides`

### 29.1 新增轮播图

**POST** `/api/slides/add`

Request Body（JSON）：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| title | String | **是** | 轮播图标题 |
| picture | String | 否 | 图片路径 |
| url | String | 否 | 跳转链接 |

### 29.2 修改 / 删除 / 查询

**POST** `/api/slides/set`  Query: `slides_id=<id>`

**GET/POST** `/api/slides/del`  Query: `slides_id=<id>`

**GET** `/api/slides/get_list`

---

## 三十、文件上传 `/upload`

### 30.1 上传文件

**POST** `/api/upload`（或任意资源路径下的 `/upload`）

Request：`multipart/form-data`，字段名 `file`

Response：
```json
{ "result": { "url": "/api/upload/filename.jpg" } }
```

错误码：`30000` 没有选择文件 / 上传失败

### 30.2 访问上传文件

**GET** `/api/upload/{filename}`

直接返回静态文件资源。

### 30.3 上传记录 CRUD

`/api/upload/{add|set|del|get_obj|get_list|count|...}`

---

## 附录一：错误码汇总

| 错误码 | 说明 |
|--------|------|
| 10000 | 用户未登录 / 操作失败 |
| 30000 | 参数错误 / 数据重复 / 业务校验失败 |
| 70000 | 目标资源不存在 |

---

## 附录二：微服务架构说明

| 服务名 | 端口 | 说明 |
|--------|------|------|
| eureka | 8100 | 注册中心 |
| spring-cloud-config-server | - | 配置中心 |
| spring-cloud-gateway | 5003 | 网关（统一入口） |
| app-user | 5001 | 用户账户服务 |
| app-project | 5000 | 主业务服务 |

**请求路由规则：**
- 路径以 `/user/**` 或 `/user_group/**` 开头 → 转发至 `app-user`
- 路径以 `/api/**` 开头 → 转发至 `app-project`

---

## 附录三：前端对接注意事项

1. **Token 传递**：登录后将 `token` 存储在本地，所有需要鉴权的请求在 Header 中加入 `x-auth-token: <token>`。
2. **文件路径**：上传接口返回的 `url` 字段（如 `/api/upload/xxx.jpg`）可直接拼接 Base URL 使用。
3. **分页查询**：`get_list` 接口通过 Query 参数 `page`（页码，从1开始）和 `limit`（每页数量）控制分页。
4. **条件过滤**：`get_list`、`get_obj`、`del` 等接口均支持在 Query 中传入字段名=值进行等值过滤，例如 `?course_category=数学&examine_state=已通过`。
5. **审核流程**：教师注册后需管理员通过 `update_examine_state` 接口审核，状态变为 `已通过` 后方可登录。课程信息同样需审核通过后才对学生可见。
6. **跨域**：Gateway 已配置全局跨域，前端开发时允许来自 `http://localhost:8080` 等地址的请求。
