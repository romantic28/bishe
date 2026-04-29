<template>
  <div class="page-container">
    <div class="page-header">
      <h2>轮播图管理</h2>
      <el-button type="primary" :icon="Plus" @click="openCreate">添加轮播图</el-button>
    </div>
    <div v-loading="loading" class="slides-grid">
      <div v-for="s in slides" :key="s.slides_id" class="slide-card">
        <div class="slide-cover">
          <img v-if="s.picture" :src="s.picture" />
          <div v-else class="no-img">暂无图片</div>
        </div>
        <div class="slide-info">
          <p class="slide-title">{{ s.title }}</p>
          <p class="slide-url">{{ s.url || '无链接' }}</p>
        </div>
        <div class="slide-actions">
          <el-button size="small" @click="openEdit(s)">编辑</el-button>
          <el-button size="small" type="danger" @click="deleteSlide(s)">删除</el-button>
        </div>
      </div>
    </div>

    <el-dialog v-model="showDialog" :title="isEdit ? '编辑轮播图' : '添加轮播图'" width="480px">
      <el-form :model="form" label-width="80px">
        <el-form-item label="标题"><el-input v-model="form.title" clearable /></el-form-item>
        <el-form-item label="跳转链接"><el-input v-model="form.url" clearable placeholder="如：/courses" /></el-form-item>
        <el-form-item label="图片">
          <el-upload :before-upload="uploadPic" :show-file-list="false" accept="image/*">
            <img v-if="form.picture" :src="form.picture" style="height:80px;border-radius:4px" />
            <el-button v-else :icon="Upload">上传图片</el-button>
          </el-upload>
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
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus, Upload } from '@element-plus/icons-vue'
import { getSlidesList, addSlides, setSlides, delSlides } from '@/api/notice'
import { uploadFile } from '@/api/upload'

const slides = ref([])
const loading = ref(false)
const saving = ref(false)
const showDialog = ref(false)
const isEdit = ref(false)
const currentId = ref(null)
const form = reactive({ title: '', url: '', picture: '' })

async function load() {
  loading.value = true
  try {
    const res = await getSlidesList({ page: 1, limit: 20 })
    slides.value = res.result?.list || []
  } finally { loading.value = false }
}

function openCreate() { isEdit.value = false; form.title = ''; form.url = ''; form.picture = ''; showDialog.value = true }
function openEdit(s) { isEdit.value = true; currentId.value = s.slides_id; form.title = s.title; form.url = s.url || ''; form.picture = s.picture || ''; showDialog.value = true }

async function uploadPic(file) { const res = await uploadFile(file); form.picture = res.result?.url || ''; return false }

async function save() {
  if (!form.title.trim()) { ElMessage.warning('请输入标题'); return }
  saving.value = true
  try {
    if (isEdit.value) await setSlides(currentId.value, form)
    else await addSlides(form)
    ElMessage.success('保存成功')
    showDialog.value = false
    load()
  } finally { saving.value = false }
}

async function deleteSlide(s) {
  await ElMessageBox.confirm(`删除「${s.title}」？`, '确认', { type: 'warning' })
  const id = s?.slides_id
  if (!id) { ElMessage.error('缺少轮播图主键，无法删除'); return }
  await delSlides({ slides_id: id })
  ElMessage.success('已删除')
  load()
}

onMounted(load)
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; h2 { font-size: 22px; font-weight: 700; } }
.slides-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 16px; }
.slide-card {
  background: #fff;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-color);
  overflow: hidden;
  .slide-cover { height: 140px; overflow: hidden; img { width: 100%; height: 100%; object-fit: cover; } .no-img { height: 100%; background: var(--bg-base); display: flex; align-items: center; justify-content: center; color: var(--text-muted); } }
  .slide-info { padding: 10px 12px; .slide-title { font-size: 14px; font-weight: 600; margin-bottom: 2px; } .slide-url { font-size: 12px; color: var(--text-muted); overflow: hidden; text-overflow: ellipsis; white-space: nowrap; } }
  .slide-actions { padding: 8px 12px; display: flex; gap: 8px; }
}
</style>
