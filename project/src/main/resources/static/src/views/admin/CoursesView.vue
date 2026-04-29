<template>
  <div class="page-container">
    <div class="page-header"><h2>课程审核</h2></div>
    <div class="search-bar">
      <el-select v-model="filterState" placeholder="审核状态" clearable style="width:140px" @change="load">
        <el-option v-for="s in ['未审核','已通过','未通过']" :key="s" :label="s" :value="s" />
      </el-select>
    </div>
    <el-table :data="courses" v-loading="loading" stripe>
      <el-table-column prop="course_name" label="课程名称" />
      <el-table-column prop="teachers_name" label="教师" width="110" />
      <el-table-column prop="course_category" label="分类" width="100" />
      <el-table-column prop="difficulty_level" label="难度" width="90" />
      <el-table-column label="审核状态" width="110">
        <template #default="{ row }">
          <el-tag :type="stateType(row.examine_state)" size="small">{{ row.examine_state || '未审核' }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="200">
        <template #default="{ row }">
          <el-button size="small" type="success" :disabled="row.examine_state === '已通过'" @click="approve(row)">通过</el-button>
          <el-button size="small" type="danger" :disabled="row.examine_state === '未通过'" @click="reject(row)">拒绝</el-button>
          <el-button size="small" @click="preview(row)">预览</el-button>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination v-model:current-page="page" :page-size="pageSize" :total="total" layout="total,prev,pager,next" background style="margin-top:16px;justify-content:flex-end;display:flex" @current-change="load" />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { useRouter } from 'vue-router'
import { getCourseList, updateCourseExamineState } from '@/api/course'

const router = useRouter()
const courses = ref([])
const loading = ref(false)
const filterState = ref('')
const page = ref(1)
const pageSize = 15
const total = ref(0)

function stateType(s) {
  return { '已通过': 'success', '未通过': 'danger', '未审核': 'warning' }[s] || 'info'
}

async function load() {
  loading.value = true
  try {
    const params = { page: page.value, limit: pageSize }
    if (filterState.value) params.examine_state = filterState.value
    const res = await getCourseList(params)
    courses.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally { loading.value = false }
}

async function approve(row) {
  await updateCourseExamineState(row.course_information_id, '已通过')
  ElMessage.success('已通过')
  load()
}

async function reject(row) {
  await updateCourseExamineState(row.course_information_id, '未通过')
  ElMessage.warning('已拒绝')
  load()
}

function preview(row) {
  router.push(`/courses/${row.course_information_id}`)
}

onMounted(load)
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 16px; h2 { font-size: 22px; font-weight: 700; } }
.search-bar { margin-bottom: 16px; }
</style>
