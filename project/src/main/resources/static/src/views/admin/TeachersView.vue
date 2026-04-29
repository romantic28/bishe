<template>
  <div class="page-container">
    <div class="page-header"><h2>教师审核</h2></div>
    <el-table :data="teachers" v-loading="loading" stripe>
      <el-table-column prop="teachers_name" label="姓名" width="120" />
      <el-table-column prop="teachers_work_number" label="工号" width="120" />
      <el-table-column prop="teachers_mobile_phone" label="手机" width="140" />
      <el-table-column prop="teacher_qualification" label="资质" />
      <el-table-column label="审核状态" width="110">
        <template #default="{ row }">
          <el-tag :type="stateType(row.examine_state)" size="small">{{ row.examine_state || '未审核' }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="200">
        <template #default="{ row }">
          <el-button size="small" type="success" :disabled="row.examine_state === '已通过'" @click="approve(row)">通过</el-button>
          <el-button size="small" type="danger" :disabled="row.examine_state === '未通过'" @click="reject(row)">拒绝</el-button>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination v-model:current-page="page" :page-size="pageSize" :total="total" layout="total,prev,pager,next" background style="margin-top:16px;justify-content:flex-end;display:flex" @current-change="load" />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { getTeacherList, updateTeacherExamineState } from '@/api/user'

const teachers = ref([])
const loading = ref(false)
const page = ref(1)
const pageSize = 15
const total = ref(0)

function stateType(s) {
  return { '已通过': 'success', '未通过': 'danger', '未审核': 'warning' }[s] || 'info'
}

async function load() {
  loading.value = true
  try {
    const res = await getTeacherList({ page: page.value, limit: pageSize })
    teachers.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally { loading.value = false }
}

async function approve(row) {
  await updateTeacherExamineState(row.teacher_user_id, '已通过')
  ElMessage.success('已通过审核')
  load()
}

async function reject(row) {
  await updateTeacherExamineState(row.teacher_user_id, '未通过')
  ElMessage.warning('已拒绝')
  load()
}

onMounted(load)
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 16px; h2 { font-size: 22px; font-weight: 700; } }
</style>
