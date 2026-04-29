从题库筛选题目

3. POST /api/subject_exam_question/add
   → 逐题添加到试卷（循环调用）

4. GET  /api/subject_exam_question/count?subject_exam_id=1
   → 确认试卷题目数量
```

### 流程二：学生参加考试并提交答案

```
1. GET  /api/subject_exam/get_list?subject_name=科目1
   → 查看可参加的考试列表

2. GET  /api/subject_exam/get_obj?subject_exam_id=1
   → 获取试卷基本信息（时长、分数线等）

3. GET  /api/subject_exam_question/get_list?subject_exam_id=1&limit=100
   → 加载试卷全部题目

4. POST /api/subject_exam_question/set?subject_exam_question_id=5
   Body: { "user_answer": "C. 紫色", "user_score": 10 }
   → 逐题提交答案并记录得分
```

### 流程三：管理员维护题库

```
1. GET  /api/subject/get_list
   → 查看所有科目列表

2. POST /api/exam_question_database/add
   → 新增题目到题库

3. POST /api/exam_question_database/set?exam_question_id=3
   Body: { "score": 15 }
   → 修改题目分值

4. GET  /api/exam_question_database/count?subject_name=科目1
   → 统计科目下题目总数
```

---

## 六、错误码说明

| 错误码 | 说明 |
|--------|------|
| 30000 | 通用业务错误（见 message 字段描述） |
| 40001 | 未登录或 token 无效 |
| 40003 | 无操作权限 |
| 50000 | 服务器内部错误 |

---

## 七、注意事项

1. **时间格式**：所有时间字段统一使用 `yyyy-MM-dd HH:mm:ss` 格式。
2. **分页默认值**：`page` 默认为 `1`，`limit` 默认为 `10`，建议组卷时将 `limit` 设置足够大（如 `9999`）以一次性加载全部题目。
3. **多选题答案分隔符**：多选题答案使用 `|` 竖线分隔，如 `A. 选项1|C. 选项3`，前端拼接和解析时需注意。
4. **冗余字段**：`subject_exam_question` 表中的 `type`、`title`、`question_item`、`answer`、`score` 均为从题库冗余复制的字段，保证历史答题记录不受题库修改影响。
5. **鉴权**：所有写操作（add / set / del）均需在请求头携带有效 `x-auth-token`，查询接口（get_obj / get_list / count）一般无需鉴权，但具体以实际部署配置为准。
