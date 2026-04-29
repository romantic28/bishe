# 收藏接口文档

## 1. 添加收藏接口

**路径**: `POST /api/collect`

**请求参数**:
```json
{
  "user_id": 2,
  "source_table": "course_information",
  "source_id": 1,
  "title": "金融投资入门",  // 可选，课程名称
  "img": "/api/upload/xxx.jpg"  // 可选，课程封面
}
```

**返回响应**:
```json
{
  "result": {
    "collect_id": 123,
    "collect_len": 5
  }
}
```

**说明**:
- `collect_id`: 新增的收藏ID
- `collect_len`: 更新后的课程收藏总数

---

## 2. 删除收藏接口

**路径**: `DELETE /api/collect/{collect_id}`

**路径参数**:
- `collect_id`: 收藏ID

**返回响应**:
```json
{
  "result": null
}
```

**说明**:
- 删除成功后自动更新课程的 `collect_len` 字段

---

## 3. 查询收藏列表接口

**路径**: `GET /api/collect/list`

**查询参数**:
- `user_id`: 用户ID
- `source_table`: 来源表名（如 `course_information`）
- `source_id`: 来源ID

**返回响应**:
```json
{
  "result": {
    "list": [
      {
        "collect_id": 1,
        "user_id": 2,
        "source_table": "course_information",
        "source_id": 1,
        "title": "金融投资入门",
        "img": "/api/upload/xxx.jpg",
        "create_time": "2024-03-20 10:30:00"
      }
    ],
    "count": 1
  }
}
```

---

## 实现细节

### 后端处理流程

1. **添加收藏**:
   - 验证必要参数（user_id, source_table, source_id）
   - 创建 Collect 记录
   - 自动更新 course_information 表的 collect_len 字段（+1）
   - 返回新增的 collect_id 和更新后的 collect_len

2. **删除收藏**:
   - 根据 collect_id 查询收藏信息
   - 获取来源表和来源ID
   - 删除收藏记录
   - 自动更新 course_information 表的 collect_len 字段（-1）

3. **查询收藏**:
   - 支持按 user_id、source_table、source_id 等条件查询
   - 返回分页列表

### 数据库字段

Collect 表结构:
- `collect_id`: 收藏ID（主键）
- `user_id`: 用户ID
- `source_table`: 来源表名
- `source_field`: 来源字段（预留）
- `source_id`: 来源ID
- `title`: 标题
- `img`: 封面图片
- `create_time`: 创建时间
- `update_time`: 更新时间

CourseInformation 表:
- `collect_len`: 收藏数（自动更新）
