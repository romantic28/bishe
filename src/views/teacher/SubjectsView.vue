<template>
  <div class="subjects-page">
    <section class="page-hero">
      <div class="hero-left">
        <h1>科目管理</h1>
        <p>统一维护教师科目信息，支持新增、编辑与删除</p>
      </div>
      <el-button type="primary" size="large" @click="showAddDialog">+ 新增科目</el-button>
    </section>

    <section class="table-card">
      <el-table
        :data="subjectList"
        stripe
        v-loading="loading"
        style="width: 100%"
      >
        <el-table-column prop="subject_id" label="ID" width="80" />
        <el-table-column prop="subject_name" label="科目名称" min-width="180" />
        <el-table-column prop="subject_desc" label="描述" min-width="260" show-overflow-tooltip>
          <template #default="{ row }">
            <span>{{ row.subject_desc || '暂无描述' }}</span>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="180" align="center">
          <template #default="{ row }">
            <el-button link type="primary" @click="handleEdit(row)">编辑</el-button>
            <el-popconfirm
              title="确定删除该科目吗？"
              confirm-button-text="确定"
              cancel-button-text="取消"
              @confirm="handleDelete(row.subject_id)"
            >
              <template #reference>
                <el-button link type="danger">删除</el-button>
              </template>
            </el-popconfirm>
          </template>
        </el-table-column>
      </el-table>

      <div class="table-footer">
        <span class="summary">共 {{ total }} 条数据</span>
        <el-pagination
          v-model:current-page="currentPage"
          v-model:page-size="pageSize"
          :page-sizes="[10, 20, 50]"
          :total="total"
          layout="total, sizes, prev, pager, next, jumper"
          @change="fetchSubjects"
        />
      </div>
    </section>

    <el-dialog
      v-model="dialogVisible"
      :title="editingId ? '编辑科目' : '新增科目'"
      width="520px"
      destroy-on-close
    >
      <el-form
        ref="formRef"
        :model="formData"
        :rules="rules"
        label-width="90px"
      >
        <el-form-item label="科目名称" prop="subject_name">
          <el-input
            v-model="formData.subject_name"
            placeholder="请输入科目名称（2-32字符）"
            maxlength="32"
            show-word-limit
          />
        </el-form-item>
        <el-form-item label="描述" prop="subject_desc">
          <el-input
            v-model="formData.subject_desc"
            type="textarea"
            rows="4"
            placeholder="请输入科目描述"
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSave">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { ElMessage } from 'element-plus'
import { getSubjectList, addSubject, setSubject, delSubject } from '@/api/subject'

const loading = ref(false)
const subjectList = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const dialogVisible = ref(false)
const editingId = ref(null)
const formRef = ref(null)
const formData = reactive({
  subject_name: '',
  subject_desc: '',
})

const rules = {
  subject_name: [
    { required: true, message: '科目名称不能为空', trigger: 'blur' },
    { min: 2, max: 32, message: '科目名称长度为2-32字符', trigger: 'blur' },
  ],
}

async function fetchSubjects() {
  loading.value = true
  try {
    const res = await getSubjectList({
      page: currentPage.value,
      limit: pageSize.value,
    })
    subjectList.value = res.data || []
    total.value = res.total || 0
  } catch (error) {
    console.error('获取科目列表失败:', error)
  } finally {
    loading.value = false
  }
}

function showAddDialog() {
  editingId.value = null
  formData.subject_name = ''
  formData.subject_desc = ''
  dialogVisible.value = true
}

function handleEdit(row) {
  editingId.value = row.subject_id
  formData.subject_name = row.subject_name
  formData.subject_desc = row.subject_desc || ''
  dialogVisible.value = true
}

async function handleSave() {
  if (!formRef.value) return

  await formRef.value.validate()

  try {
    if (editingId.value) {
      await setSubject(editingId.value, formData)
      ElMessage.success('编辑成功')
    } else {
      await addSubject(formData)
      ElMessage.success('新增成功')
    }
    dialogVisible.value = false
    fetchSubjects()
  } catch (error) {
    console.error('保存失败:', error)
  }
}

async function handleDelete(id) {
  if (!id) {
    ElMessage.error('缺少科目主键，无法删除')
    return
  }
  try {
    await delSubject({ subject_id: id })
    ElMessage.success('删除成功')
    fetchSubjects()
  } catch (error) {
    console.error('删除失败:', error)
  }
}

fetchSubjects()
</script>

<style scoped lang="scss">
.subjects-page {
  padding: 4px;

  .page-hero {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 16px;
    padding: 18px 20px;
    border-radius: 12px;
    background: linear-gradient(135deg, #f4f8ff 0%, #eef3ff 100%);
    border: 1px solid #dce7ff;

    .hero-left {
      h1 {
        margin: 0;
        font-size: 28px;
        font-weight: 700;
        color: #1e2a3a;
      }

      p {
        margin: 8px 0 0;
        color: #61708a;
        font-size: 14px;
      }
    }
  }

  .table-card {
    background: #fff;
    border-radius: 12px;
    border: 1px solid #e8ecf4;
    padding: 14px 14px 8px;
    box-shadow: 0 8px 24px rgba(29, 52, 97, 0.05);

    .table-footer {
      margin-top: 14px;
      display: flex;
      align-items: center;
      justify-content: space-between;

      .summary {
        color: #7f8ea3;
        font-size: 13px;
      }
    }
  }
}
</style>
