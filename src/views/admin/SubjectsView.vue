<template>
  <div class="page-container">
    <div class="page-header">
      <h2>科目管理</h2>
      <el-button type="primary" :icon="Plus" @click="openCreate">新增科目</el-button>
    </div>

    <el-table :data="subjects" v-loading="loading" stripe>
      <el-table-column prop="subject_name" label="科目名称" min-width="180" />
      <el-table-column prop="subject_desc" label="科目简介" min-width="260" show-overflow-tooltip>
        <template #default="{ row }">
          {{ row.subject_desc || '—' }}
        </template>
      </el-table-column>
      <el-table-column prop="subject_id" label="编号" width="100">
        <template #default="{ row }">
          {{ row.subject_id || '—' }}
        </template>
      </el-table-column>
      <el-table-column label="操作" width="180">
        <template #default="{ row }">
          <el-button size="small" @click="openEdit(row)">编辑</el-button>
          <el-button size="small" type="danger" @click="removeSubject(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-pagination
      v-model:current-page="page"
      :page-size="pageSize"
      :total="total"
      layout="total,prev,pager,next"
      background
      style="margin-top:16px;justify-content:flex-end;display:flex"
      @current-change="load"
    />

    <el-dialog v-model="showDialog" :title="isEdit ? '编辑科目' : '新增科目'" width="520px">
      <el-form :model="form" label-width="80px">
        <el-form-item label="科目名称">
          <el-input v-model="form.subject_name" maxlength="50" clearable placeholder="请输入科目名称" />
        </el-form-item>
        <el-form-item label="科目简介">
          <el-input v-model="form.subject_desc" type="textarea" :rows="4" maxlength="300" show-word-limit placeholder="请输入科目简介" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="showDialog = false">取消</el-button>
        <el-button type="primary" :loading="saving" @click="save">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import { addSubject, delSubject, getSubjectList, setSubject } from '@/api/subject'

const subjects = ref([])
const loading = ref(false)
const saving = ref(false)
const showDialog = ref(false)
const isEdit = ref(false)
const currentId = ref(null)
const page = ref(1)
const pageSize = 15
const total = ref(0)
const form = reactive({ subject_name: '', subject_desc: '' })

async function load() {
  loading.value = true
  try {
    const res = await getSubjectList({ page: page.value, limit: pageSize })
    subjects.value = res.data || []
    total.value = res.total || 0
  } finally {
    loading.value = false
  }
}

function resetForm() {
  form.subject_name = ''
  form.subject_desc = ''
  currentId.value = null
}

function openCreate() {
  isEdit.value = false
  resetForm()
  showDialog.value = true
}

function openEdit(row) {
  isEdit.value = true
  currentId.value = row.subject_id
  form.subject_name = row.subject_name || ''
  form.subject_desc = row.subject_desc || ''
  showDialog.value = true
}

async function save() {
  if (!form.subject_name.trim()) {
    ElMessage.warning('请输入科目名称')
    return
  }

  saving.value = true
  try {
    const payload = {
      subject_name: form.subject_name.trim(),
      subject_desc: form.subject_desc.trim(),
    }

    if (isEdit.value) await setSubject(currentId.value, payload)
    else await addSubject(payload)

    ElMessage.success(isEdit.value ? '科目已更新' : '科目已新增')
    showDialog.value = false
    load()
  } finally {
    saving.value = false
  }
}

async function removeSubject(row) {
  if (!row?.subject_id) {
    ElMessage.error('缺少科目主键，无法删除')
    return
  }

  await ElMessageBox.confirm(`确定删除科目「${row.subject_name}」吗？`, '提示', { type: 'warning' })
  await delSubject({ subject_id: row.subject_id })
  ElMessage.success('科目已删除')
  load()
}

onMounted(load)
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
  h2 { font-size: 22px; font-weight: 700; }
}
</style>
