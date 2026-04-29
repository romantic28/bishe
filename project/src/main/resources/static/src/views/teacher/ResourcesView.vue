<template>
  <div class="resources-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <p class="eyebrow">Teaching Resource Studio</p>
        <h2>教学资源</h2>
        <p class="hero-desc">按课程、章节与资源状态管理教学素材，统一上传、发布、预览与维护课堂内容。</p>
      </div>
      <div class="hero-actions">
        <div class="stat-card">
          <span class="stat-label">资源总数</span>
          <strong>{{ total }}</strong>
        </div>
        <div class="stat-card accent-green">
          <span class="stat-label">已发布</span>
          <strong>{{ publishedCount }}</strong>
        </div>
        <div class="stat-card accent-amber">
          <span class="stat-label">草稿</span>
          <strong>{{ draftCount }}</strong>
        </div>
        <el-button type="primary" :icon="Plus" class="upload-btn" @click="openUploadDialog()">上传资源</el-button>
      </div>
    </div>

    <div class="filter-card">
      <div class="filter-head">
        <div>
          <h3>资源筛选</h3>
          <p>先定位课程，再按章节、状态与类型快速缩小范围。</p>
        </div>
        <el-button
          v-if="filterCourseId"
          :icon="Setting"
          plain
          @click="openChapterDialog()"
        >新增章节</el-button>
      </div>

      <div class="filter-grid">
        <el-select
          v-model="filterCourseId"
          placeholder="选择课程"
          clearable
          class="filter-item"
          @change="onCourseChange"
        >
          <el-option
            v-for="c in myCourses"
            :key="c.course_information_id"
            :label="c.course_name"
            :value="c.course_information_id"
          />
        </el-select>

        <el-select
          v-model="filterChapterId"
          placeholder="选择章节"
          clearable
          class="filter-item"
          :disabled="!filterCourseId"
        >
          <el-option
            v-for="ch in filteredChapters"
            :key="ch.chapter_id"
            :label="ch.chapter_name"
            :value="ch.chapter_id"
          />
        </el-select>

        <el-select v-model="filterStatus" placeholder="资源状态" clearable class="filter-item">
          <el-option label="草稿" value="draft" />
          <el-option label="已发布" value="published" />
        </el-select>

        <el-select v-model="filterType" placeholder="资源类型" clearable class="filter-item">
          <el-option label="视频" value="video" />
          <el-option label="文档" value="document" />
          <el-option label="图片" value="image" />
          <el-option label="音频" value="audio" />
        </el-select>

        <div class="filter-actions">
          <el-button type="primary" @click="handleSearch">查询</el-button>
          <el-button @click="handleReset">重置</el-button>
        </div>
      </div>
    </div>

    <div class="table-card">
      <div class="table-head">
        <div>
          <h3>资源列表</h3>
          <p>支持预览、编辑、发布撤回与删除等完整资源管理操作。</p>
        </div>
      </div>

      <el-table :data="resources" v-loading="loading" stripe class="resources-table">
        <el-table-column label="资源" min-width="260">
          <template #default="{ row }">
            <div class="resource-cell">
              <div class="resource-icon" :class="`type-${row.resource_type}`">
                {{ typeMap[row.resource_type]?.icon || '📦' }}
              </div>
              <div>
                <div class="resource-title">{{ row.resource_title }}</div>
                <div class="resource-meta">{{ row.teacher_name || '未知教师' }} · {{ formatDateTime(row.create_time) }}</div>
              </div>
            </div>
          </template>
        </el-table-column>

        <el-table-column label="所属课程" min-width="180">
          <template #default="{ row }">
            <div class="relation-cell">
              <strong>{{ getCourseName(row) }}</strong>
            </div>
          </template>
        </el-table-column>

        <el-table-column label="所属章节" min-width="180">
          <template #default="{ row }">
            <div class="relation-cell muted">
              {{ getChapterName(row) }}
            </div>
          </template>
        </el-table-column>

        <el-table-column label="类型" width="110" align="center">
          <template #default="{ row }">
            <el-tag :type="typeMap[row.resource_type]?.color" size="small" effect="light">
              {{ typeMap[row.resource_type]?.label || row.resource_type }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column label="状态" width="110" align="center">
          <template #default="{ row }">
            <div class="state-pill" :class="row.status === 'published' ? 'is-published' : 'is-draft'">
              <span class="state-dot" />
              {{ row.status === 'published' ? '已发布' : '草稿' }}
            </div>
          </template>
        </el-table-column>

        <el-table-column label="文件大小" width="110" align="center">
          <template #default="{ row }">
            {{ formatSize(row.file_size) }}
          </template>
        </el-table-column>

        <el-table-column label="点击数" prop="hits" width="90" align="center" />

        <el-table-column label="操作" width="290" fixed="right">
          <template #default="{ row }">
            <el-button size="small" @click="openPreview(row)">预览</el-button>
            <el-button size="small" @click="openUploadDialog(row)">编辑</el-button>
            <el-button
              v-if="row.status === 'draft'"
              size="small"
              type="success"
              @click="handlePublish(row)"
            >发布</el-button>
            <el-button
              v-else
              size="small"
              type="warning"
              @click="handleUnpublish(row)"
            >撤回</el-button>
            <el-popconfirm
              :title="`确定删除「${row.resource_title}」吗？`"
              confirm-button-text="删除"
              cancel-button-text="取消"
              confirm-button-type="danger"
              @confirm="handleDel(row)"
            >
              <template #reference>
                <el-button size="small" type="danger">删除</el-button>
              </template>
            </el-popconfirm>
          </template>
        </el-table-column>
      </el-table>

      <el-empty
        v-if="!loading && resources.length === 0"
        description="暂无教学资源，点击上方上传资源开始整理内容"
        class="resource-empty"
      />

      <div class="pagination-wrap">
        <el-pagination
          v-model:current-page="page"
          :page-size="pageSize"
          :total="total"
          layout="total, prev, pager, next"
          background
          @current-change="load"
        />
      </div>
    </div>

    <ResourceUploadDialog
      v-model="showUploadDialog"
      :edit-data="editingResource"
      :courses="myCourses"
      @success="onResourceSaved"
    />

    <ChapterDialog
      v-model="showChapterDialog"
      :course-id="filterCourseId"
      :edit-data="editingChapter"
      @success="onChapterSaved"
    />

    <ResourcePreviewDrawer
      v-model="showPreviewDrawer"
      :resource="previewResource"
    />
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { Plus, Setting } from '@element-plus/icons-vue'
import {
  getResourceList,
  getChapterList,
  publishResource,
  unpublishResource,
  delResource,
} from '@/api/teachingResource'
import { getCourseList } from '@/api/course'
import { getTeacherUserById } from '@/api/user'
import { useUserStore } from '@/stores/user'
import ResourceUploadDialog from '@/components/teacher/ResourceUploadDialog.vue'
import ChapterDialog from '@/components/teacher/ChapterDialog.vue'
import ResourcePreviewDrawer from '@/components/teacher/ResourcePreviewDrawer.vue'

const userStore = useUserStore()

// ── 数据 ──
const resources = ref([])
const myCourses = ref([])
const chaptersMap = reactive({})
const loading = ref(false)
const page = ref(1)
const pageSize = 15
const total = ref(0)
// teacher_user 表的主键，通过 get_user_by_id 获取，不同于 user 表的 userId
const teacherUserId = ref(null)

// ── 筛选 ──
const filterCourseId = ref(null)
const filterChapterId = ref(null)
const filterStatus = ref('')
const filterType = ref('')

const filteredChapters = computed(() => {
  if (!filterCourseId.value) return []
  return chaptersMap[filterCourseId.value] || []
})

const publishedCount = computed(() => resources.value.filter(item => item.status === 'published').length)
const draftCount = computed(() => resources.value.filter(item => item.status !== 'published').length)

// ── 弹窗状态 ──
const showUploadDialog = ref(false)
const editingResource = ref(null)
const showChapterDialog = ref(false)
const editingChapter = ref(null)
const showPreviewDrawer = ref(false)
const previewResource = ref(null)

// ── 常量 ──
const typeMap = {
  video:    { label: '视频', icon: '🎬', color: 'danger' },
  document: { label: '文档', icon: '📄', color: 'primary' },
  audio:    { label: '音频', icon: '🎵', color: 'success' },
  image:    { label: '图片', icon: '🖼️', color: 'warning' },
}

// ── 加载数据 ──
async function load() {
  loading.value = true
  try {
    const params = {
      page: page.value,
      limit: pageSize,
    }
    if (teacherUserId.value) params.teacher_user_id = teacherUserId.value
    if (filterCourseId.value) params.course_information_id = filterCourseId.value
    if (filterChapterId.value) params.chapter_id = filterChapterId.value
    if (filterStatus.value) params.status = filterStatus.value
    if (filterType.value) params.resource_type = filterType.value

    const res = await getResourceList(params)
    resources.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally {
    loading.value = false
  }
}

async function loadCourses() {
  // Step1: 先用 user 表的 userId 调 get_user_by_id，拿到 teacher_user 表的主键
  if (userStore.userId && !teacherUserId.value) {
    try {
      const res = await getTeacherUserById(userStore.userId)
      // 响应结构: { teacher_user: { teacher_user_id: N, ... }, user: { ... } }
      teacherUserId.value = res?.teacher_user?.teacher_user_id ?? null
    } catch {
      teacherUserId.value = null
    }
  }

  // Step2: 用 teacher_user_id 查该教师的课程（course_information.teacher_user 存的是 teacher_user_id）
  if (!teacherUserId.value) {
    ElMessage.warning('未找到教师信息，无法加载课程')
    return
  }
  const res = await getCourseList({ teacher_user: teacherUserId.value, page: 1, limit: 100 })
  myCourses.value = res.result?.list || []
  // 预加载每门课的章节
  for (const c of myCourses.value) {
    loadChapters(c.course_information_id)
  }
}

async function loadChapters(courseId) {
  if (chaptersMap[courseId]) return
  try {
    const res = await getChapterList(courseId)
    chaptersMap[courseId] = res.result?.list || []
  } catch {
    chaptersMap[courseId] = []
  }
}

// ── 筛选操作 ──
function onCourseChange(courseId) {
  filterChapterId.value = null
  if (courseId) loadChapters(courseId)
  handleSearch()
}

function handleSearch() {
  page.value = 1
  load()
}

function handleReset() {
  filterCourseId.value = null
  filterChapterId.value = null
  filterStatus.value = ''
  filterType.value = ''
  page.value = 1
  load()
}

// ── 上传/编辑 ──
function openUploadDialog(row = null) {
  editingResource.value = row
  showUploadDialog.value = true
}

function onResourceSaved() {
  load()
}

// ── 章节 ──
function openChapterDialog(chapter = null) {
  editingChapter.value = chapter
  showChapterDialog.value = true
}

function onChapterSaved() {
  if (filterCourseId.value) {
    delete chaptersMap[filterCourseId.value]
    loadChapters(filterCourseId.value)
  }
}

// ── 预览 ──
function openPreview(row) {
  previewResource.value = row
  showPreviewDrawer.value = true
}

// ── 发布/撤回 ──
async function handlePublish(row) {
  try {
    await publishResource(row.teaching_resources_id)
    ElMessage.success('发布成功')
    load()
  } catch {}
}

async function handleUnpublish(row) {
  try {
    await unpublishResource(row.teaching_resources_id)
    ElMessage.success('已撤回发布')
    load()
  } catch {}
}

// ── 删除 ──
async function handleDel(row) {
  try {
    const id = row?.teaching_resources_id
    if (!id) {
      ElMessage.error('缺少资源主键，无法删除')
      return
    }
    await delResource(id)
    ElMessage.success('删除成功')
    load()
  } catch {}
}

// ── 工具函数 ──
function formatSize(bytes) {
  if (!bytes) return '-'
  if (bytes >= 1024 * 1024) return (bytes / 1024 / 1024).toFixed(1) + ' MB'
  if (bytes >= 1024) return (bytes / 1024).toFixed(0) + ' KB'
  return bytes + ' B'
}

function formatDateTime(value) {
  if (!value) return '--'
  const date = new Date(value)
  if (Number.isNaN(date.getTime())) return String(value)
  const pad = (num) => String(num).padStart(2, '0')
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}:${pad(date.getSeconds())}`
}

function getCourseName(row) {
  const id = Number(row.course_information_id || row.course_id || 0)
  const course = myCourses.value.find(item => Number(item.course_information_id) === id)
  return course?.course_name || row.course_name || '未关联课程'
}

function getChapterName(row) {
  const courseId = Number(row.course_information_id || row.course_id || 0)
  const chapterId = Number(row.chapter_id || row.course_chapter_id || 0)
  const chapters = chaptersMap[courseId] || []
  const chapter = chapters.find(item => Number(item.chapter_id) === chapterId)
  return chapter?.chapter_name || row.chapter_name || '未关联章节'
}

onMounted(async () => {
  await loadCourses()
  load()
})
</script>

<style lang="scss" scoped>
.resources-page {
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
    radial-gradient(circle at top left, rgba(45, 212, 191, 0.2), transparent 32%),
    linear-gradient(135deg, #111827 0%, #0f766e 58%, #14b8a6 100%);
  box-shadow: 0 22px 48px rgba(20, 184, 166, 0.14);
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

.hero-copy h2 {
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

.accent-green {
  background: rgba(34, 197, 94, 0.2);
}

.accent-amber {
  background: rgba(245, 158, 11, 0.22);
}

.upload-btn {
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
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  gap: 16px;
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
  grid-template-columns: repeat(4, minmax(0, 1fr)) auto;
  gap: 12px;
  align-items: center;
}

.filter-item {
  width: 100%;
}

.filter-actions {
  display: flex;
  gap: 10px;
  justify-content: flex-end;
}

.resource-cell {
  display: flex;
  align-items: center;
  gap: 14px;
}

.resource-icon {
  width: 44px;
  height: 44px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  background: #f3f4f6;
}

.type-video { background: #fee2e2; }
.type-document { background: #dbeafe; }
.type-audio { background: #dcfce7; }
.type-image { background: #fef3c7; }

.resource-title {
  font-weight: 700;
  color: #111827;
}

.resource-meta {
  margin-top: 4px;
  font-size: 12px;
  color: #6b7280;
}

.relation-cell {
  display: flex;
  align-items: center;
  min-height: 44px;
  color: #111827;
  line-height: 1.6;
}

.relation-cell strong {
  font-size: 14px;
  font-weight: 700;
}

.relation-cell.muted {
  color: #4b5563;
}

.state-pill {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 6px 12px;
  border-radius: 999px;
  font-size: 12px;
  font-weight: 700;
}

.state-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: currentColor;
}

.is-published {
  color: #15803d;
  background: #f0fdf4;
  border: 1px solid #bbf7d0;
}

.is-draft {
  color: #b45309;
  background: #fffbeb;
  border: 1px solid #fde68a;
}

.resources-table :deep(.el-table__body tr:hover > td) {
  background: #f0fdfa !important;
}

.resources-table :deep(.el-table__row td) {
  padding-top: 14px;
  padding-bottom: 14px;
}

.resource-empty {
  margin-top: 28px;
}

.pagination-wrap {
  display: flex;
  justify-content: flex-end;
  margin-top: 18px;
}

@media (max-width: 1100px) {
  .hero-panel,
  .filter-head,
  .table-head {
    flex-direction: column;
    align-items: stretch;
  }

  .filter-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 768px) {
  .filter-grid {
    grid-template-columns: 1fr;
  }

  .filter-actions {
    justify-content: stretch;
    flex-direction: column;
  }
}
</style>
