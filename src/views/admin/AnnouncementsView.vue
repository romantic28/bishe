<template>
  <div class="page-container">
    <div class="page-header">
      <h2>公告管理</h2>
      <el-button type="primary" :icon="Plus" @click="openCreate">发布公告</el-button>
    </div>
    <el-table :data="notices" v-loading="loading" stripe>
      <el-table-column prop="title" label="标题" />
      <el-table-column prop="create_time" label="发布时间" width="180" :formatter="fmtTime" />
      <el-table-column label="操作" width="160">
        <template #default="{ row }">
          <el-button size="small" @click="openEdit(row)">编辑</el-button>
          <el-button size="small" type="danger" @click="deleteNotice(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination v-model:current-page="page" :page-size="pageSize" :total="total" layout="prev,pager,next" background style="margin-top:16px;justify-content:center;display:flex" @current-change="load" />

    <el-dialog v-model="showDialog" :title="isEdit ? '编辑公告' : '发布公告'" width="560px">
      <el-form :model="form" label-width="70px">
        <el-form-item label="标题">
          <el-input v-model="form.title" clearable />
        </el-form-item>
        <el-form-item label="内容">
          <el-input v-model="form.content" type="textarea" :rows="5" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showDialog = false">取消</el-button>
        <el-button type="primary" :loading="saving" @click="save">{{ isEdit ? '保存' : '发布' }}</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import { getNoticeList, addNotice, setNotice, delNotice } from '@/api/notice'

const notices = ref([])
const loading = ref(false)
const saving = ref(false)
const showDialog = ref(false)
const isEdit = ref(false)
const currentId = ref(null)
const page = ref(1)
const pageSize = 15
const total = ref(0)
const form = reactive({ title: '', content: '' })

function fmtTime(row) {
  const val = row.create_time
  if (!val) return '—'
  const d = new Date(val)
  if (isNaN(d.getTime())) return val
  const pad = n => String(n).padStart(2, '0')
  return `${d.getFullYear()}-${pad(d.getMonth()+1)}-${pad(d.getDate())} ${pad(d.getHours())}:${pad(d.getMinutes())}:${pad(d.getSeconds())}`
}

async function load() {
  loading.value = true
  try {
    const res = await getNoticeList({ page: page.value, limit: pageSize, sort: 'create_time', order: 'desc' })
    notices.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally { loading.value = false }
}

function openCreate() {
  isEdit.value = false; form.title = ''; form.content = ''
  showDialog.value = true
}

function openEdit(row) {
  isEdit.value = true; currentId.value = row.notice_id
  form.title = row.title; form.content = row.content || ''
  showDialog.value = true
}

async function save() {
  if (!form.title.trim()) { ElMessage.warning('请输入标题'); return }
  saving.value = true
  try {
    if (isEdit.value) await setNotice(currentId.value, form)
    else await addNotice(form)
    ElMessage.success(isEdit.value ? '已更新' : '发布成功')
    showDialog.value = false
    load()
  } finally { saving.value = false }
}

async function deleteNotice(row) {
  const id = row?.notice_id
  if (!id) {
    ElMessage.error('缺少公告主键，无法删除')
    return
  }
  await ElMessageBox.confirm(`删除公告「${row.title}」？`, '警告', { type: 'warning' })
  await delNotice({ notice_id: id })
  ElMessage.success('已删除')
  load()
}

onMounted(load)
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; h2 { font-size: 22px; font-weight: 700; } }
</style>
