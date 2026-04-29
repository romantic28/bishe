<template>
  <div class="scores-container">
    <div class="header">
      <h1>我的成绩</h1>
    </div>

    <!-- 成绩列表 -->
    <el-table
      :data="scoreList"
      stripe
      style="width: 100%"
      v-loading="loading"
    >
      <el-table-column prop="exam_name" label="试卷名称" />
      <el-table-column prop="subject_name" label="科目" width="120" />
      <el-table-column prop="create_time" label="提交时间" width="180" />
      <el-table-column label="状态" width="120">
        <template #default="{ row }">
          <el-tag v-if="row.score_state === 1" type="success">已批改</el-tag>
          <el-tag v-else type="warning">待批改</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="成绩" width="150">
        <template #default="{ row }">
          <div v-if="row.score_state === 1" class="score-display">
            <span class="objective">客观: {{ row.objective_score }}</span>
            <span class="subjective">主观: {{ row.subjective_score }}</span>
            <span class="total">总分: {{ row.score }}</span>
          </div>
          <div v-else class="score-display">
            <span class="objective">客观: {{ row.objective_score }}</span>
            <span class="waiting">主观: 待批改</span>
          </div>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="100" align="center">
        <template #default="{ row }">
          <el-button link type="primary" @click="handleViewDetail(row)">查看详情</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 分页 -->
    <div class="pagination">
      <el-pagination
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :page-sizes="[10, 20, 50]"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        @change="fetchScores"
      />
    </div>

    <!-- 成绩详情对话框 -->
    <el-dialog
      v-model="detailVisible"
      title="成绩详情"
      width="600px"
    >
      <div v-if="selectedScore" class="detail-content">
        <div class="detail-item">
          <span class="label">试卷名称：</span>
          <span class="value">{{ selectedScore.exam_name }}</span>
        </div>
        <div class="detail-item">
          <span class="label">科目：</span>
          <span class="value">{{ selectedScore.subject_name }}</span>
        </div>
        <div class="detail-item">
          <span class="label">提交时间：</span>
          <span class="value">{{ selectedScore.create_time }}</span>
        </div>
        <div class="detail-item">
          <span class="label">客观题得分：</span>
          <span class="value">{{ selectedScore.objective_score }}</span>
        </div>
        <div class="detail-item">
          <span class="label">主观题得分：</span>
          <span class="value">
            {{ selectedScore.score_state === 1 ? selectedScore.subjective_score : '待批改' }}
          </span>
        </div>
        <div class="detail-item">
          <span class="label">总分：</span>
          <span class="value total">{{ selectedScore.score }}</span>
        </div>
        <div v-if="selectedScore.comment_desc" class="detail-item">
          <span class="label">教师评语：</span>
          <span class="value">{{ selectedScore.comment_desc }}</span>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getAnswerList } from '@/api/question'

const loading = ref(false)
const scoreList = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const detailVisible = ref(false)
const selectedScore = ref(null)

// 获取成绩列表
async function fetchScores() {
  loading.value = true
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value,
    }
    const res = await getAnswerList(params)
    scoreList.value = res.data || []
    total.value = res.total || 0
  } catch (error) {
    console.error('获取成绩列表失败:', error)
  } finally {
    loading.value = false
  }
}

// 查看详情
function handleViewDetail(row) {
  selectedScore.value = row
  detailVisible.value = true
}

// 初始化
onMounted(() => {
  fetchScores()
})
</script>

<style scoped lang="scss">
.scores-container {
  padding: 20px;

  .header {
    margin-bottom: 20px;

    h1 {
      margin: 0;
      font-size: 24px;
    }
  }

  .score-display {
    display: flex;
    flex-direction: column;
    gap: 4px;
    font-size: 12px;

    span {
      &.objective {
        color: #666;
      }

      &.subjective {
        color: #666;
      }

      &.waiting {
        color: #f59e0b;
      }

      &.total {
        font-weight: bold;
        color: #333;
      }
    }
  }

  .pagination {
    display: flex;
    justify-content: flex-end;
    margin-top: 20px;
  }

  .detail-content {
    display: flex;
    flex-direction: column;
    gap: 15px;

    .detail-item {
      display: flex;
      gap: 10px;

      .label {
        font-weight: bold;
        color: #666;
        min-width: 100px;
      }

      .value {
        color: #333;
        flex: 1;

        &.total {
          font-weight: bold;
          color: #0ea5e9;
        }
      }
    }
  }
}
</style>
