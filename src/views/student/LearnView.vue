<template>
  <div class="learn-page" v-loading="loading">
    <div v-if="hasAccess" class="learn-shell">
      <section class="hero-panel">
        <div class="hero-copy">
          <p class="hero-kicker">Learning Studio</p>
          <h1>{{ course?.course_name || '课程学习' }}</h1>
          <p class="hero-subtitle">
            {{ course?.teachers_name || '未知教师' }}
            <span v-if="course?.course_category"> · {{ course.course_category }}</span>
          </p>
        </div>
        <div class="hero-stats">
          <div class="stat-pill">
            <strong>{{ chapters.length }}</strong>
            <span>章节</span>
          </div>
          <div class="stat-pill">
            <strong>{{ resources.length }}</strong>
            <span>资源</span>
          </div>
          <div class="stat-pill accent">
            <strong>{{ watchProgress }}%</strong>
            <span>进度</span>
          </div>
        </div>
      </section>

      <div class="learn-layout">
        <section class="player-panel">
          <div class="video-frame">
            <div class="video-glow"></div>

            <video
              v-if="isVideoResource && currentResourceUrl"
              ref="videoEl"
              class="video-player"
              controls
              preload="auto"
              :src="currentResourceUrl"
              @timeupdate="onTimeUpdate"
              @ended="onVideoEnded"
            >你的浏览器不支持视频播放</video>

            <div v-else-if="isAudioResource && currentResourceUrl" class="media-shell audio-shell">
              <div class="audio-badge">AUDIO</div>
              <h3>{{ currentResource?.resource_title || '音频资源' }}</h3>
              <p>当前资源为音频，可直接在线播放学习。</p>
              <audio
                ref="audioEl"
                class="audio-player"
                controls
                preload="auto"
                :src="currentResourceUrl"
                @timeupdate="onAudioTimeUpdate"
                @ended="onAudioEnded"
              />
            </div>

            <div v-else-if="isImageResource && currentResourceUrl" class="media-shell image-shell">
              <img :src="currentResourceUrl" class="image-player" :alt="currentResource?.resource_title || '图片资源'" />
            </div>

            <div v-else-if="isDocumentResource && currentResourceUrl" class="media-shell document-shell">
              <iframe v-if="isPdfResource" :src="currentResourceUrl" class="document-frame" />
              <div v-else class="file-fallback">
                <div class="file-badge">DOC</div>
                <h3>{{ currentResource?.resource_title || '文档资源' }}</h3>
                <p>当前文档暂不支持在线预览，请点击下方按钮打开或下载文件。</p>
                <div class="file-actions">
                  <el-button type="primary" round @click="openResourceFile">打开文件</el-button>
                  <el-button round @click="downloadResourceFile">下载文件</el-button>
                </div>
              </div>
            </div>

            <div v-else-if="currentResourceUrl" class="media-shell file-shell">
              <div class="file-badge">FILE</div>
              <h3>{{ currentResource?.resource_title || '资源文件' }}</h3>
              <p>当前资源类型暂不支持内嵌展示，可直接打开文件查看。</p>
              <div class="file-actions">
                <el-button type="primary" round @click="openResourceFile">打开文件</el-button>
                <el-button round @click="downloadResourceFile">下载文件</el-button>
              </div>
            </div>

            <div v-else class="video-empty">
              <el-empty description="当前章节暂无可预览资源" />
            </div>
          </div>

          <div v-if="currentResource" class="content-card">
            <div class="content-head">
              <div>
                <p class="content-label">当前学习内容</p>
                <h2>{{ currentResource.resource_title || currentChapterTitle }}</h2>
                <p class="content-meta">{{ currentResource.teachers_name || course?.teachers_name || '未知教师' }}</p>
              </div>
              <el-button type="primary" :loading="checkinLoading" round @click="handleCheckin">手动打卡</el-button>
            </div>

            <div class="progress-card">
              <div class="progress-text">
                <span>学习进度</span>
                <strong>{{ watchProgress }}%</strong>
              </div>
              <el-progress :percentage="watchProgress" :stroke-width="10" :show-text="false" />
            </div>

            <p class="content-desc">
              {{ currentResource.resource_profile || currentResource.resource_introduction || currentResource.resource_description || '请开始学习当前资源内容。' }}
            </p>
          </div>

          <el-empty v-else class="content-card empty-card" description="暂无学习内容" />
        </section>

        <aside class="chapter-sidebar">
          <div class="sidebar-head">
            <p>Course Outline</p>
            <h3>课程章节</h3>
          </div>

          <div v-if="chapters.length" class="chapter-list">
            <div
              v-for="(chapter, idx) in chapters"
              :key="getChapterId(chapter) || idx"
              class="chapter-block"
              :class="{ active: currentChapterId === getChapterId(chapter) }"
            >
              <button
                type="button"
                class="chapter-item"
                :class="{ active: currentChapterId === getChapterId(chapter) }"
                @click="selectChapter(chapter)"
              >
                <span class="chapter-index">{{ String(idx + 1).padStart(2, '0') }}</span>
                <div class="chapter-main">
                  <span class="chapter-name">{{ getChapterTitle(chapter, idx) }}</span>
                  <span class="chapter-count">{{ getChapterResources(chapter).length }} 个资源</span>
                </div>
                <span class="chapter-arrow">→</span>
              </button>

              <div v-if="getChapterResources(chapter).length" class="resource-sublist">
                <button
                  v-for="resource in getChapterResources(chapter)"
                  :key="getResourceId(resource)"
                  type="button"
                  class="resource-item"
                  :class="{ active: getResourceId(currentResource) === getResourceId(resource) }"
                  @click="selectResource(chapter, resource)"
                >
                  <span class="resource-type">{{ getResourceTypeLabel(resource.resource_type) }}</span>
                  <div class="resource-info">
                    <span class="resource-title">{{ resource.resource_title || '未命名资源' }}</span>
                    <span class="resource-desc">{{ getResourcePreviewText(resource) }}</span>
                  </div>
                </button>
              </div>
            </div>
          </div>
          <el-empty v-else description="暂无章节" />
        </aside>
      </div>
    </div>

    <div v-else-if="!loading" class="locked-state">
      <div class="locked-card">
        <p class="locked-kicker">Access Required</p>
        <h2>请先选课后再开始学习</h2>
        <p>当前课程内容仅对已选课学生开放，完成选课后即可进入学习页观看资源。</p>
        <el-button type="primary" round @click="goCourseDetail">返回课程详情</el-button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, onBeforeUnmount, computed, nextTick } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { addLearningBehavior, getLearningBehaviorList } from '@/api/learn'
import { useUserStore } from '@/stores/user'
import { getCourseObj, getCourseSelectionList } from '@/api/course'
import { getChapterList, getPublishedResourceList } from '@/api/teachingResource'
import dayjs from 'dayjs'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const courseId = computed(() => Number(route.params.id || route.query.courseId))

const videoEl = ref(null)
const audioEl = ref(null)
const loading = ref(false)
const checkinLoading = ref(false)
const watchProgress = ref(0)
const studyStartTime = ref(Date.now())
const course = ref(null)
const chapters = ref([])
const resources = ref([])
const currentChapterId = ref(null)
const currentResource = ref(null)
const hasAccess = ref(false)
const completedResourceIds = ref(new Set())

const BASE_URL = 'http://localhost:5003'

function fullUrl(path) {
  if (!path) return ''
  if (path.startsWith('http')) return path
  return BASE_URL + path
}

function normalizeResource(item) {
  if (!Array.isArray(item)) return item
  return {
    teaching_resources_id: item[0],
    chapter_id: item[1],
    course_information_id: item[2],
    resource_title: item[3],
    resource_type: item[4],
    resource_file: item[5],
    resource_description: item[6],
    resource_order: item[7],
    duration: item[8],
    file_size: item[9],
    create_time: item[10],
    chapter_name: item[11],
    course_number: item[12],
    status: item[13] === 1 ? 'published' : item[13],
    course_name: item[14],
  }
}

function getResourceId(resource) {
  return Number(resource?.teaching_resources_id ?? resource?.resource_id ?? 0) || null
}

function getResourceFileUrl(resource) {
  return fullUrl(resource?.resource_file || resource?.teaching_content || '')
}

async function loadCompletedCheckins() {
  if (!userStore.isLoggedIn) return
  try {
    const res = await getLearningBehaviorList({
      student_users: userStore.userId,
      source_table: 'teaching_resources',
      page: 1,
      limit: 500,
    })
    const list = res.result?.list || res.data || []
    completedResourceIds.value = new Set(
      list
        .filter(item => Number(item?.vuser_ideo_completion_rate ?? 0) >= 1 || String(item?.watch_progress || '') === '100%')
        .map(item => Number(item?.source_id ?? 0))
        .filter(Boolean)
    )
  } catch {}
}

const currentResourceUrl = computed(() => getResourceFileUrl(currentResource.value))
const isVideoResource = computed(() => currentResource.value?.resource_type === 'video')
const isAudioResource = computed(() => currentResource.value?.resource_type === 'audio')
const isImageResource = computed(() => currentResource.value?.resource_type === 'image')
const isDocumentResource = computed(() => currentResource.value?.resource_type === 'document')
const isPdfResource = computed(() => currentResourceUrl.value.toLowerCase().includes('.pdf'))
const currentChapterTitle = computed(() => {
  const chapter = chapters.value.find(item => getChapterId(item) === currentChapterId.value)
  return chapter ? getChapterTitle(chapter) : '未命名章节'
})

onMounted(async () => {
  await loadData()
  await loadCompletedCheckins()
  if (currentResource.value && completedResourceIds.value.has(getResourceId(currentResource.value))) {
    watchProgress.value = 100
  }
  studyStartTime.value = Date.now()
})

onBeforeUnmount(() => {
  saveBehavior()
})

async function loadData() {
  if (!courseId.value) return ElMessage.error('课程参数无效')
  loading.value = true
  try {
    const [courseRes, chapterRes, resourceRes, selectionRes] = await Promise.allSettled([
      getCourseObj({ course_information_id: courseId.value }),
      getChapterList(courseId.value),
      getPublishedResourceList({ course_information_id: courseId.value, page: 1, limit: 500 }),
      userStore.isLoggedIn
        ? getCourseSelectionList({ source_id: courseId.value, source_user_id: userStore.userId ?? userStore.studentId ?? undefined, page: 1, limit: 10 })
        : Promise.resolve({ result: { list: [] } }),
    ])

    if (courseRes.status === 'fulfilled') course.value = courseRes.value.result?.obj || null
    if (chapterRes.status === 'fulfilled') {
      chapters.value = (chapterRes.value.result?.list || chapterRes.value.data || []).slice().sort((a, b) => Number(a.chapter_order || 0) - Number(b.chapter_order || 0))
    }
    if (resourceRes.status === 'fulfilled') {
      const rawResources = resourceRes.value.result?.list || resourceRes.value.data || []
      resources.value = rawResources.map(normalizeResource)
    }
    if (selectionRes.status === 'fulfilled') hasAccess.value = (selectionRes.value.result?.list || selectionRes.value.data || []).length > 0

    if (hasAccess.value) initCurrentContent()
  } finally {
    loading.value = false
  }
}

function getChapterId(chapter) {
  return chapter?.chapter_id ?? chapter?.course_chapter_id ?? null
}

function getChapterTitle(chapter, index = 0) {
  return chapter?.chapter_title || chapter?.chapter_name || `第${index + 1}章`
}

function getChapterResources(chapter) {
  const chapterId = getChapterId(chapter)
  return resources.value.filter(item => Number(item.chapter_id ?? item.course_chapter_id ?? item.source_id ?? 0) === Number(chapterId))
}

function getResourcePreviewText(resource) {
  return resource?.resource_description || resource?.resource_introduction || `${getResourceTypeLabel(resource?.resource_type)}资源`
}

function getResourceTypeLabel(type) {
  const map = {
    video: '视频',
    audio: '音频',
    image: '图片',
    document: '文档',
  }
  return map[type] || '文件'
}

function pickPreferredResource(resourceList = []) {
  return resourceList.find(item => item.resource_type === 'video' && getResourceFileUrl(item))
    || resourceList.find(item => getResourceFileUrl(item))
    || resourceList[0]
    || null
}

function initCurrentContent() {
  const chapterId = Number(route.query.chapterId)
  const resourceId = Number(route.query.resourceId || route.query.lectureId)
  if (resourceId) {
    const target = resources.value.find(item => Number(item.teaching_resources_id ?? item.resource_id ?? 0) === resourceId)
    if (target) {
      const targetChapter = chapters.value.find(item => getChapterId(item) === Number(target.chapter_id ?? target.course_chapter_id ?? 0))
      if (targetChapter) {
        selectResource(targetChapter, target)
        return
      }
      currentResource.value = target
      currentChapterId.value = Number(target.chapter_id ?? target.course_chapter_id ?? 0) || null
      return
    }
  }
  const targetChapter = chapterId ? chapters.value.find(item => getChapterId(item) === chapterId) : chapters.value[0]
  if (targetChapter) selectChapter(targetChapter)
  else currentResource.value = pickPreferredResource(resources.value)
}

async function selectChapter(chapter) {
  currentChapterId.value = getChapterId(chapter)
  const targetResource = pickPreferredResource(getChapterResources(chapter)) || pickPreferredResource(resources.value)
  if (targetResource) {
    await selectResource(chapter, targetResource)
    return
  }
  await saveBehavior()
  currentResource.value = null
  watchProgress.value = 0
  studyStartTime.value = Date.now()
}

async function selectResource(chapter, resource) {
  await saveBehavior()
  currentChapterId.value = getChapterId(chapter)
  currentResource.value = resource
  watchProgress.value = completedResourceIds.value.has(getResourceId(resource)) ? 100 : 0
  studyStartTime.value = Date.now()
  await nextTick()
  if (isVideoResource.value && videoEl.value) videoEl.value.load()
  if (isAudioResource.value && audioEl.value) audioEl.value.load()
}

function onTimeUpdate() {
  const v = videoEl.value
  if (v && v.duration) watchProgress.value = Math.round((v.currentTime / v.duration) * 100)
}

function onVideoEnded() {
  watchProgress.value = 100
  const resourceId = getResourceId(currentResource.value)
  if (resourceId) completedResourceIds.value.add(resourceId)
  saveBehavior()
  ElMessage.success('本节学习完成！')
}

function onAudioTimeUpdate() {
  const a = audioEl.value
  if (a && a.duration) watchProgress.value = Math.round((a.currentTime / a.duration) * 100)
}

function onAudioEnded() {
  watchProgress.value = 100
  const resourceId = getResourceId(currentResource.value)
  if (resourceId) completedResourceIds.value.add(resourceId)
  saveBehavior()
  ElMessage.success('本节学习完成！')
}

function openResourceFile() {
  if (!currentResourceUrl.value) return
  window.open(currentResourceUrl.value, '_blank')
}

function downloadResourceFile() {
  if (!currentResourceUrl.value) return
  const link = document.createElement('a')
  link.href = currentResourceUrl.value
  link.download = currentResource.value?.resource_title || 'resource'
  link.click()
}

async function saveBehavior() {
  if (!userStore.isLoggedIn || !currentResource.value || !course.value) return
  const duration = (Date.now() - studyStartTime.value) / 60000
  if (duration < 0.1) return
  const hour = new Date().getHours()
  let period = '上午'
  if (hour >= 12 && hour < 18) period = '下午'
  else if (hour >= 18) period = '晚上'

  try {
    await addLearningBehavior({
      course_number: course.value.course_number,
      course_name: course.value.course_name,
      course_category: course.value.course_category,
      teacher_user: course.value.teacher_user,
      teachers_name: course.value.teachers_name,
      student_users: userStore.userId,
      student_name: userStore.nickname,
      study_date: dayjs().format('YYYY-MM-DD'),
      learning_duration: parseFloat(duration.toFixed(2)),
      learning_period: period,
      watch_progress: `${watchProgress.value}%`,
      vuser_ideo_completion_rate: watchProgress.value / 100,
      source_table: 'teaching_resources',
      source_id: currentResource.value.teaching_resources_id ?? currentResource.value.resource_id,
      source_user_id: userStore.userId,
      create_by: userStore.userId,
    })
  } catch {}
}

async function handleCheckin() {
  checkinLoading.value = true
  try {
    await saveBehavior()
    if (watchProgress.value >= 100) {
      const resourceId = getResourceId(currentResource.value)
      if (resourceId) completedResourceIds.value.add(resourceId)
    }
    studyStartTime.value = Date.now()
    ElMessage.success('打卡成功！继续加油 🎉')
  } finally {
    checkinLoading.value = false
  }
}

function goCourseDetail() {
  router.push(`/course/${courseId.value}`)
}
</script>

<style lang="scss" scoped>
.learn-page {
  min-height: 100%;
  padding: 20px;
  background:
    radial-gradient(circle at top left, rgba(72, 102, 255, 0.2), transparent 28%),
    radial-gradient(circle at right center, rgba(28, 201, 255, 0.12), transparent 25%),
    linear-gradient(180deg, #0b1020 0%, #11182d 100%);
}

.learn-shell {
  display: flex;
  flex-direction: column;
  gap: 18px;
}

.hero-panel {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
  padding: 24px 28px;
  border: 1px solid rgba(255, 255, 255, 0.08);
  border-radius: 28px;
  background: linear-gradient(135deg, rgba(23, 30, 58, 0.95), rgba(34, 43, 86, 0.92));
  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.28);
  backdrop-filter: blur(14px);
}

.hero-kicker,
.locked-kicker,
.sidebar-head p,
.content-label {
  margin: 0 0 8px;
  font-size: 12px;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  color: rgba(166, 184, 255, 0.78);
}

.hero-copy h1,
.locked-card h2,
.content-head h2 {
  margin: 0;
  color: #fff;
  font-size: 32px;
  font-weight: 700;
}

.hero-subtitle,
.locked-card p,
.content-meta,
.content-desc {
  margin: 10px 0 0;
  color: rgba(226, 232, 255, 0.72);
  line-height: 1.7;
}

.hero-stats {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.stat-pill {
  min-width: 92px;
  padding: 14px 16px;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.06);
  border: 1px solid rgba(255, 255, 255, 0.08);
  text-align: center;
}

.stat-pill strong {
  display: block;
  color: #fff;
  font-size: 24px;
}

.stat-pill span {
  color: rgba(226, 232, 255, 0.7);
  font-size: 12px;
}

.stat-pill.accent {
  background: linear-gradient(135deg, rgba(95, 76, 255, 0.34), rgba(0, 201, 255, 0.2));
}

.learn-layout {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 340px;
  gap: 18px;
}

.player-panel,
.chapter-sidebar,
.locked-card {
  border: 1px solid rgba(255, 255, 255, 0.08);
  border-radius: 28px;
  background: rgba(15, 21, 40, 0.9);
  box-shadow: 0 20px 50px rgba(0, 0, 0, 0.24);
  backdrop-filter: blur(16px);
}

.player-panel {
  padding: 18px;
}

.video-frame {
  position: relative;
  overflow: hidden;
  border-radius: 24px;
  background: #030712;
  aspect-ratio: 16 / 9;
  border: 1px solid rgba(255, 255, 255, 0.06);
}

.video-glow {
  position: absolute;
  inset: -80px auto auto 12%;
  width: 320px;
  height: 320px;
  border-radius: 50%;
  background: radial-gradient(circle, rgba(70, 118, 255, 0.22), transparent 70%);
  pointer-events: none;
}

.video-player,
.video-empty,
.media-shell {
  position: relative;
  z-index: 1;
  width: 100%;
  height: 100%;
}

.video-player {
  display: block;
}

.video-empty,
.media-shell {
  display: flex;
  align-items: center;
  justify-content: center;
}

.media-shell {
  flex-direction: column;
  gap: 16px;
  padding: 28px;
  text-align: center;
  color: rgba(226, 232, 255, 0.88);
}

.audio-shell,
.document-shell,
.file-shell {
  background: linear-gradient(180deg, rgba(10, 16, 31, 0.9), rgba(18, 28, 48, 0.92));
}

.audio-badge,
.file-badge {
  padding: 8px 14px;
  border-radius: 999px;
  background: rgba(98, 123, 255, 0.24);
  border: 1px solid rgba(124, 145, 255, 0.32);
  font-size: 12px;
  letter-spacing: 0.18em;
  color: #dbe4ff;
}

.audio-shell h3,
.document-shell h3,
.file-shell h3 {
  margin: 0;
  color: #fff;
  font-size: 28px;
}

.audio-shell p,
.document-shell p,
.file-shell p {
  margin: 0;
  max-width: 520px;
  line-height: 1.7;
  color: rgba(226, 232, 255, 0.72);
}

.audio-player {
  width: min(100%, 560px);
}

.image-shell {
  padding: 12px;
}

.image-player {
  position: relative;
  z-index: 1;
  width: 100%;
  height: 100%;
  object-fit: contain;
  border-radius: 18px;
}

.document-frame {
  position: relative;
  z-index: 1;
  width: 100%;
  height: 100%;
  border: none;
}

.file-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.content-card {
  margin-top: 18px;
  padding: 22px;
  border-radius: 24px;
  background: linear-gradient(180deg, rgba(255, 255, 255, 0.98), rgba(240, 245, 255, 0.95));
}

.content-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 16px;
}

.content-head h2 {
  color: #111827;
  font-size: 28px;
}

.content-meta {
  color: #60708f;
  margin-top: 8px;
}

.progress-card {
  margin-top: 18px;
  padding: 16px 18px;
  border-radius: 20px;
  background: #eef4ff;
}

.progress-text {
  display: flex;
  justify-content: space-between;
  margin-bottom: 10px;
  color: #4b5d80;
}

.progress-text strong {
  color: #2a4fff;
}

.content-desc {
  color: #475569;
  word-break: break-all;
}

.empty-card {
  background: rgba(255, 255, 255, 0.96);
}

.chapter-sidebar {
  padding: 20px;
}

.sidebar-head {
  padding-bottom: 14px;
  margin-bottom: 14px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.08);
}

.sidebar-head h3 {
  margin: 0;
  color: #fff;
  font-size: 22px;
}

.chapter-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.chapter-block {
  border-radius: 22px;
  background: rgba(255, 255, 255, 0.03);
  border: 1px solid rgba(255, 255, 255, 0.04);
  overflow: hidden;
}

.chapter-block.active {
  border-color: rgba(109, 138, 255, 0.28);
  background: rgba(255, 255, 255, 0.05);
}

.chapter-item {
  width: 100%;
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 14px;
  border: none;
  background: transparent;
  color: #d7e1ff;
  cursor: pointer;
  transition: transform 0.2s ease, background 0.2s ease, border-color 0.2s ease;
}

.chapter-item:hover {
  transform: translateY(-2px);
  background: rgba(255, 255, 255, 0.04);
}

.chapter-item.active {
  background: linear-gradient(135deg, rgba(73, 96, 214, 0.34), rgba(37, 211, 255, 0.12));
  box-shadow: inset 0 0 0 1px rgba(255, 255, 255, 0.08);
}

.chapter-index {
  width: 42px;
  height: 42px;
  border-radius: 14px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 13px;
  font-weight: 700;
  color: #fff;
  background: rgba(255, 255, 255, 0.08);
  flex-shrink: 0;
}

.chapter-main {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  gap: 5px;
  text-align: left;
}

.chapter-name {
  font-size: 14px;
  line-height: 1.45;
}

.chapter-count,
.chapter-arrow {
  color: rgba(215, 225, 255, 0.58);
  font-size: 12px;
}

.resource-sublist {
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding: 0 12px 12px;
}

.resource-item {
  width: 100%;
  display: flex;
  align-items: flex-start;
  gap: 10px;
  padding: 12px;
  border: 1px solid rgba(255, 255, 255, 0.06);
  border-radius: 16px;
  background: rgba(6, 10, 24, 0.42);
  color: #d7e1ff;
  text-align: left;
  cursor: pointer;
  transition: border-color 0.2s ease, transform 0.2s ease, background 0.2s ease;
}

.resource-item:hover {
  transform: translateY(-1px);
  border-color: rgba(109, 138, 255, 0.26);
  background: rgba(18, 28, 52, 0.68);
}

.resource-item.active {
  border-color: rgba(79, 157, 255, 0.48);
  background: linear-gradient(135deg, rgba(66, 92, 214, 0.28), rgba(28, 181, 224, 0.18));
}

.resource-type {
  flex-shrink: 0;
  min-width: 44px;
  padding: 4px 8px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.08);
  font-size: 11px;
  line-height: 1.4;
  color: rgba(226, 232, 255, 0.88);
  text-align: center;
}

.resource-info {
  min-width: 0;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.resource-title {
  font-size: 13px;
  line-height: 1.5;
  color: #fff;
}

.resource-desc {
  font-size: 12px;
  line-height: 1.5;
  color: rgba(215, 225, 255, 0.58);
  display: -webkit-box;
  -webkit-box-orient: vertical;
  -webkit-line-clamp: 2;
  overflow: hidden;
}

.locked-state {
  min-height: 70vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

.locked-card {
  max-width: 560px;
  padding: 40px;
  text-align: center;
}

.locked-card h2 {
  color: #fff;
}

@media (max-width: 1100px) {
  .learn-layout {
    grid-template-columns: 1fr;
  }

  .chapter-sidebar {
    order: -1;
  }
}

@media (max-width: 768px) {
  .learn-page {
    padding: 14px;
  }

  .hero-panel,
  .player-panel,
  .chapter-sidebar,
  .locked-card {
    border-radius: 22px;
  }

  .hero-panel,
  .content-head {
    flex-direction: column;
    align-items: flex-start;
  }

  .hero-copy h1,
  .content-head h2,
  .locked-card h2 {
    font-size: 26px;
  }
}
</style>
