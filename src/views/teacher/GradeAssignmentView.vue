<template>
  <div class="grade-assignment-page">
    <div class="hero-panel">
      <div>
        <p class="eyebrow">Assignment Review</p>
        <h2>批改作业</h2>
        <p class="hero-desc">查看该作业下的提交记录，快速进入评分并掌握整体完成情况。</p>
      </div>
      <div class="hero-stats">
        <div class="stat-card">
          <span class="stat-label">提交数</span>
          <strong>{{ homeworks.length }}</strong>
        </div>
        <div class="stat-card accent-green">
          <span class="stat-label">已评分</span>
          <strong>{{ gradedCount }}</strong>
        </div>
        <div class="stat-card accent-amber">
          <span class="stat-label">待批改</span>
          <strong>{{ pendingCount }}</strong>
        </div>
      </div>
    </div>

    <div class="table-card">
      <div class="table-head">
        <div>
          <h3>提交列表</h3>
          <p>点击右侧“评分”即可打开当前学生的作业评分弹窗。</p>
        </div>
      </div>

      <el-table :data="homeworks" v-loading="loading" stripe>
        <el-table-column label="学生" min-width="160">
          <template #default="{ row }">
            <div class="student-cell">
              <div class="student-avatar">{{ (row.student_name || '学').slice(0, 1) }}</div>
              <div>
                <div class="student-name">{{ row.student_name || '未命名学生' }}</div>
                <div class="student-meta">学员提交记录</div>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="job_title" label="作业" min-width="360" show-overflow-tooltip />
        <el-table-column prop="date_of_submission" label="提交时间" width="180" />
        <el-table-column label="作业文件" width="120" align="center">
          <template #default="{ row }">
            <a v-if="row.job_file" :href="row.job_file" target="_blank" class="file-link">查看</a>
            <span v-else class="muted-text">未上传</span>
          </template>
        </el-table-column>
        <el-table-column label="评分" width="120" align="center">
          <template #default="{ row }">
            <span v-if="row.teacher_rating != null" class="score-value">{{ row.teacher_rating }}</span>
            <el-tag v-else type="warning" effect="light">待批改</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="120" align="center">
          <template #default="{ row }">
            <el-button size="small" type="primary" @click="openGrade(row)">评分</el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <el-dialog v-model="showGrade" title="批改作业" width="460px">
      <el-form :model="gradeForm" label-width="80px">
        <el-form-item label="评分">
          <el-input-number v-model="gradeForm.teacher_rating" :min="0" :max="100" style="width:100%" />
        </el-form-item>
        <el-form-item label="评语">
          <el-input v-model="gradeForm.feedback_comments" type="textarea" :rows="4" placeholder="请输入对本次作业的评语" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showGrade = false">取消</el-button>
        <el-button type="primary" :loading="grading" @click="submitGrade">提交评分</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { getStudentHomeworkList, setStudentHomework } from '@/api/exam'

const route = useRoute()
const workId = computed(() => Number(route.params.id))
const homeworks = ref([])
const loading = ref(false)
const showGrade = ref(false)
const grading = ref(false)
const currentHw = ref(null)
const gradeForm = reactive({ teacher_rating: 0, feedback_comments: '' })

const gradedCount = computed(() => homeworks.value.filter(item => item.teacher_rating != null).length)
const pendingCount = computed(() => homeworks.value.filter(item => item.teacher_rating == null).length)

async function load() {
  loading.value = true
  try {
    const res = await getStudentHomeworkList({ arrangement_no: String(workId.value), page: 1, limit: 100 })
    homeworks.value = res.result?.list || []
  } finally { loading.value = false }
}

function openGrade(row) {
  currentHw.value = row
  gradeForm.teacher_rating = row.teacher_rating ?? 0
  gradeForm.feedback_comments = row.feedback_comments || ''
  showGrade.value = true
}

async function submitGrade() {
  grading.value = true
  try {
    await setStudentHomework(currentHw.value.student_homework_id, gradeForm)
    ElMessage.success('评分成功')
    showGrade.value = false
    load()
  } finally { grading.value = false }
}

onMounted(load)
</script>

<style lang="scss" scoped>
.grade-assignment-page {
  padding: 0;
}

.hero-panel {
  display: flex;
  justify-content: space-between;
  gap: 20px;
  padding: 24px 28px;
  margin-bottom: 18px;
  border-radius: 18px;
  background: linear-gradient(135deg, #0f172a 0%, #1d4ed8 100%);
  color: #fff;
}

.eyebrow {
  margin: 0 0 8px;
  font-size: 12px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(255, 255, 255, 0.7);
}

.hero-panel h2 {
  margin: 0;
  font-size: 30px;
  font-weight: 700;
}

.hero-desc {
  margin: 10px 0 0;
  max-width: 520px;
  font-size: 14px;
  line-height: 1.7;
  color: rgba(255, 255, 255, 0.82);
}

.hero-stats {
  display: flex;
  gap: 14px;
  align-items: stretch;
}

.stat-card {
  min-width: 112px;
  padding: 16px 18px;
  border-radius: 16px;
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

.accent-green {
  background: rgba(22, 163, 74, 0.24);
}

.accent-amber {
  background: rgba(245, 158, 11, 0.24);
}

.table-card {
  padding: 18px;
  border-radius: 18px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 14px 32px rgba(15, 23, 42, 0.06);
}

.table-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 14px;
}

.table-head h3 {
  margin: 0;
  font-size: 18px;
  font-weight: 700;
  color: #111827;
}

.table-head p {
  margin: 6px 0 0;
  font-size: 13px;
  color: #6b7280;
}

.student-cell {
  display: flex;
  align-items: center;
  gap: 12px;
}

.student-avatar {
  width: 38px;
  height: 38px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%);
  color: #1d4ed8;
  font-weight: 700;
}

.student-name {
  font-weight: 600;
  color: #111827;
}

.student-meta,
.muted-text {
  font-size: 12px;
  color: #9ca3af;
}

.file-link {
  color: #2563eb;
  font-weight: 600;
  text-decoration: none;
}

.file-link:hover {
  text-decoration: underline;
}

.score-value {
  color: #16a34a;
  font-weight: 700;
  font-size: 18px;
}

@media (max-width: 900px) {
  .hero-panel {
    flex-direction: column;
  }

  .hero-stats {
    flex-wrap: wrap;
  }
}
</style>
