<template>
  <div class="page-container">
    <div class="page-header">
      <h2>学生管理</h2>
      <div style="display:flex;gap:8px">
        <el-upload :before-upload="importExcel" accept=".xlsx,.xls" :show-file-list="false">
          <el-button :icon="Upload">Excel导入</el-button>
        </el-upload>
        <el-button :icon="Download" @click="exportExcel">导出</el-button>
      </div>
    </div>
    <div class="search-bar">
      <el-input v-model="keyword" placeholder="搜索姓名/学号" :prefix-icon="Search" clearable style="width:280px" @clear="load" @keyup.enter="load" />
    </div>
    <el-table :data="students" v-loading="loading" stripe>
      <el-table-column prop="student_users_id" label="ID" width="70" />
      <el-table-column prop="student_name" label="姓名" width="120" />
      <el-table-column prop="student_number" label="学号" width="140" />
      <el-table-column prop="student_mobile_phone" label="手机号" width="140" />
      <el-table-column prop="create_time" label="注册时间" :formatter="formatCreateTime" />
      <el-table-column label="操作" width="100">
        <template #default="{ row }">
          <el-button size="small" type="danger" @click="deleteUser(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination v-model:current-page="page" :page-size="pageSize" :total="total" layout="total,prev,pager,next" background style="margin-top:16px;justify-content:flex-end;display:flex" @current-change="load" />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Search, Upload, Download } from '@element-plus/icons-vue'
import { getStudentList, importStudents, exportStudents, delStudentUser } from '@/api/user'

const students = ref([])
const loading = ref(false)
const keyword = ref('')
const page = ref(1)
const pageSize = 15
const total = ref(0)

function formatCreateTime(row) {
  const val = row?.create_time
  if (!val) return '—'

  const timestamp = Number(val)
  const date = Number.isNaN(timestamp)
    ? new Date(val)
    : new Date(String(timestamp).length === 10 ? timestamp * 1000 : timestamp)

  if (Number.isNaN(date.getTime())) return val

  const pad = n => String(n).padStart(2, '0')
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}:${pad(date.getSeconds())}`
}

async function load() {
  loading.value = true
  try {
    const params = { page: page.value, limit: pageSize }
    if (keyword.value) params.student_name = keyword.value
    const res = await getStudentList(params)
    students.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally { loading.value = false }
}

async function toggleState(row) {}

async function deleteUser(row) {
  await ElMessageBox.confirm(`确定删除学生「${row.student_name || row.student_number}」？`, '警告', { type: 'warning' })
  const id = row?.student_users_id
  if (!id) { ElMessage.error('缺少学生主键，无法删除'); return }
  await delStudentUser({ student_users_id: id })
  ElMessage.success('已删除')
  load()
}

async function importExcel(file) {
  try {
    await importStudents(file)
    ElMessage.success('导入成功')
    load()
  } catch { ElMessage.error('导入失败') }
  return false
}

async function exportExcel() {
  const res = await exportStudents({})
  const url = URL.createObjectURL(new Blob([res]))
  const a = document.createElement('a')
  a.href = url; a.download = '学生花名册.xlsx'; a.click()
  URL.revokeObjectURL(url)
}

onMounted(load)
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; h2 { font-size: 22px; font-weight: 700; } }
.search-bar { margin-bottom: 16px; }
</style>
