<template>
  <div class="question-bank-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <p class="eyebrow">Question Authoring Center</p>
        <h1>题库管理</h1>
        <p class="hero-desc">集中管理题库内容，支持按科目和题型筛选，并快速完成新增、预览、编辑与删除。</p>
      </div>
      <div class="hero-actions">
        <div class="stat-card">
          <span class="stat-label">题目总数</span>
          <strong>{{ total }}</strong>
        </div>
        <div class="stat-card accent-blue">
          <span class="stat-label">当前页</span>
          <strong>{{ currentPage }}</strong>
        </div>
        <div class="stat-card accent-violet">
          <span class="stat-label">已加载题型</span>
          <strong>{{ usedTypeCount }}</strong>
        </div>
        <el-button type="primary" class="create-btn" @click="showAddDialog">新增题目</el-button>
      </div>
    </div>

    <div class="filter-card">
      <div class="filter-head">
        <div>
          <h3>题库筛选</h3>
          <p>按科目和题型定位题目，快速进入预览或编辑流程。</p>
        </div>
      </div>

      <div class="filter-grid">
        <el-select
          v-model="filters.subject_id"
          placeholder="选择科目"
          clearable
          class="filter-item"
          @change="handleFilterChange"
        >
          <el-option
            v-for="subject in subjects"
            :key="subject.subject_id"
            :label="subject.subject_name"
            :value="subject.subject_id"
          />
        </el-select>

        <el-select
          v-model="filters.question_type"
          placeholder="选择题型"
          clearable
          class="filter-item"
          @change="handleFilterChange"
        >
          <el-option label="单选题" value="1" />
          <el-option label="多选题" value="2" />
          <el-option label="判断题" value="3" />
          <el-option label="简答题" value="4" />
          <el-option label="填空题" value="5" />
        </el-select>
      </div>
    </div>

    <div class="table-card">
      <div class="table-head">
        <div>
          <h3>题目列表</h3>
          <p>支持题目预览、编辑和删除操作。</p>
        </div>
      </div>

      <el-table :data="questionList" stripe v-loading="loading" class="question-table">
        <el-table-column label="题目" min-width="360">
          <template #default="{ row }">
            <div class="question-cell">
              <div class="question-badge">{{ getQuestionTypeShort(row.question_type) }}</div>
              <div>
                <div class="question-title">{{ row.question_title }}</div>
                <div class="question-meta">{{ getQuestionTypeName(row.question_type) }} · {{ row.question_score || 0 }} 分</div>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column label="题型" width="110" align="center">
          <template #default="{ row }">
            <el-tag size="small" effect="light" :type="getQuestionTypeColor(row.question_type)">
              {{ getQuestionTypeName(row.question_type) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="question_score" label="分值" width="90" align="center" />
        <el-table-column label="操作" width="220" align="center">
          <template #default="{ row }">
            <el-button link type="primary" @click="handlePreview(row)">预览</el-button>
            <el-button link type="primary" @click="handleEdit(row)">编辑</el-button>
            <el-popconfirm
              title="确定删除该题目吗？"
              confirm-button-text="确定"
              cancel-button-text="取消"
              @confirm="handleDelete(row)"
            >
              <template #reference>
                <el-button link type="danger">删除</el-button>
              </template>
            </el-popconfirm>
          </template>
        </el-table-column>
      </el-table>

      <div class="pagination-wrap">
        <el-pagination
          v-model:current-page="currentPage"
          v-model:page-size="pageSize"
          :page-sizes="[10, 20, 50]"
          :total="total"
          layout="total, sizes, prev, pager, next, jumper"
          @change="fetchQuestions"
        />
      </div>
    </div>

    <QuestionDialog
      v-model="dialogVisible"
      :question="editingQuestion"
      :subjects="subjects"
      @save="handleSave"
    />

    <QuestionPreview
      v-model="previewVisible"
      :question="previewQuestion"
    />
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { getQuestionList, addQuestion, setQuestion, delQuestion } from '@/api/question'
import { getSubjectList } from '@/api/subject'
import QuestionDialog from '@/components/QuestionDialog.vue'
import QuestionPreview from '@/components/QuestionPreview.vue'

const loading = ref(false)
const questionList = ref([])
const subjects = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const filters = reactive({
  subject_id: null,
  question_type: null,
})

const dialogVisible = ref(false)
const previewVisible = ref(false)
const editingQuestion = ref(null)
const previewQuestion = ref(null)

const questionTypeMap = {
  '1': '单选题',
  '2': '多选题',
  '3': '判断题',
  '4': '简答题',
  '5': '填空题',
}

const questionTypeShortMap = {
  '1': '单',
  '2': '多',
  '3': '判',
  '4': '简',
  '5': '填',
}

const questionTypeColorMap = {
  '1': 'primary',
  '2': 'success',
  '3': 'warning',
  '4': 'danger',
  '5': 'info',
}

const usedTypeCount = computed(() => new Set(questionList.value.map(item => String(item.question_type || ''))).size)

function getQuestionTypeName(type) {
  return questionTypeMap[String(type)] || '未知'
}

function getQuestionTypeShort(type) {
  return questionTypeShortMap[String(type)] || '题'
}

function getQuestionTypeColor(type) {
  return questionTypeColorMap[String(type)] || 'info'
}

async function fetchSubjects() {
  try {
    const res = await getSubjectList({ limit: 100 })
    subjects.value = res.data || []
  } catch (error) {
    console.error('获取科目列表失败:', error)
  }
}

async function fetchQuestions() {
  loading.value = true
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value,
      ...filters,
    }
    const res = await getQuestionList(params)
    questionList.value = res.data || []
    total.value = res.total || 0
  } catch (error) {
    console.error('获取题目列表失败:', error)
  } finally {
    loading.value = false
  }
}

function handleFilterChange() {
  currentPage.value = 1
  fetchQuestions()
}

function showAddDialog() {
  editingQuestion.value = null
  dialogVisible.value = true
}

function handleEdit(row) {
  editingQuestion.value = { ...row }
  dialogVisible.value = true
}

function handlePreview(row) {
  previewQuestion.value = row
  previewVisible.value = true
}

async function handleSave(data) {
  try {
    const id = editingQuestion.value?.exam_question_database_id ?? editingQuestion.value?.exam_question_id
    if (id) {
      await setQuestion(id, data)
      ElMessage.success('编辑成功')
    } else {
      await addQuestion(data)
      ElMessage.success('新增成功')
    }
    dialogVisible.value = false
    fetchQuestions()
  } catch (error) {
    console.error('保存失败:', error)
  }
}

async function handleDelete(row) {
  try {
    const id = row?.exam_question_id ?? row?.exam_question_database_id
    if (!id) {
      ElMessage.error('缺少题目主键，无法删除')
      return
    }
    await delQuestion({ exam_question_id: id })
    ElMessage.success('删除成功')
    fetchQuestions()
  } catch (error) {
    console.error('删除失败:', error)
  }
}

onMounted(() => {
  fetchSubjects()
  fetchQuestions()
})
</script>

<style scoped lang="scss">
.question-bank-page {
  padding: 0;
}

.hero-panel {
  display: flex;
  justify-content: space-between;
  gap: 20px;
  padding: 26px 28px;
  margin-bottom: 18px;
  border-radius: 22px;
  color: #fff;
  background:
    radial-gradient(circle at top left, rgba(244, 114, 182, 0.18), transparent 32%),
    linear-gradient(135deg, #111827 0%, #581c87 56%, #7c3aed 100%);
  box-shadow: 0 22px 48px rgba(124, 58, 237, 0.16);
}

.hero-copy {
  max-width: 620px;
}

.eyebrow {
  margin: 0 0 8px;
  font-size: 12px;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  color: rgba(255, 255, 255, 0.68);
}

.hero-copy h1 {
  margin: 0;
  font-size: 34px;
  font-weight: 800;
}

.hero-desc {
  margin: 12px 0 0;
  font-size: 14px;
  line-height: 1.8;
  color: rgba(255, 255, 255, 0.84);
}

.hero-actions {
  display: flex;
  align-items: stretch;
  gap: 14px;
  flex-wrap: wrap;
  justify-content: flex-end;
}

.stat-card {
  min-width: 116px;
  padding: 16px 18px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.12);
  backdrop-filter: blur(10px);
}

.stat-label {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  color: rgba(255, 255, 255, 0.72);
}

.stat-card strong {
  font-size: 30px;
  line-height: 1;
}

.accent-blue {
  background: rgba(59, 130, 246, 0.24);
}

.accent-violet {
  background: rgba(167, 139, 250, 0.22);
}

.create-btn {
  align-self: flex-start;
}

.filter-card,
.table-card {
  padding: 18px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15, 23, 42, 0.06);
}

.filter-card {
  margin-bottom: 18px;
}

.filter-head,
.table-head {
  margin-bottom: 14px;
}

.filter-head h3,
.table-head h3 {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: #111827;
}

.filter-head p,
.table-head p {
  margin: 8px 0 0;
  font-size: 13px;
  color: #6b7280;
}

.filter-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 220px));
  gap: 12px;
}

.filter-item {
  width: 100%;
}

.question-cell {
  display: flex;
  align-items: center;
  gap: 14px;
}

.question-badge {
  width: 42px;
  height: 42px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #ede9fe 0%, #ddd6fe 100%);
  color: #6d28d9;
  font-weight: 800;
}

.question-title {
  font-weight: 700;
  color: #111827;
}

.question-meta {
  margin-top: 4px;
  font-size: 12px;
  color: #6b7280;
}

.question-table :deep(.el-table__body tr:hover > td) {
  background: #faf5ff !important;
}

.question-table :deep(.el-table__row td) {
  padding-top: 14px;
  padding-bottom: 14px;
}

.pagination-wrap {
  display: flex;
  justify-content: flex-end;
  margin-top: 18px;
}

@media (max-width: 900px) {
  .hero-panel {
    flex-direction: column;
  }

  .hero-actions {
    flex-wrap: wrap;
  }

  .filter-grid {
    grid-template-columns: 1fr;
  }
}
</style>
