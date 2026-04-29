<template>
  <div class="course-detail" v-loading="loading">
    <div v-if="course" class="detail-inner">
      <!-- 顶部信息区 -->
      <div class="detail-hero">
        <div class="hero-info">
          <div class="hero-tags">
            <el-tag type="info" size="small">{{ course.course_category }}</el-tag>
            <el-tag v-if="course.difficulty_level" size="small" style="margin-left:8px">{{ course.difficulty_level }}</el-tag>
          </div>
          <h1 class="hero-title">{{ course.course_name }}</h1>
          <p class="hero-intro">{{ course.course_introduction }}</p>
          <div class="hero-meta">
            <span><el-icon><User /></el-icon> {{ course.teachers_name }}</span>
            <span><el-icon><View /></el-icon> {{ course.hits || 0 }} 次点击</span>
            <span><el-icon><Star /></el-icon> {{ course.collect_len || 0 }} 收藏</span>
          </div>
          <div class="hero-actions">
            <el-button type="primary" size="large" :loading="enrollLoading" @click="handleEnroll">
              {{ enrolled ? '继续学习' : '立即选课' }}
            </el-button>
            <el-button :type="collected ? 'warning' : 'default'" size="large" :icon="Star" @click="toggleCollect">
              {{ collected ? '已收藏' : '收藏' }}
            </el-button>
          </div>
        </div>
        <div class="hero-cover">
          <img v-if="course.course_cover" :src="course.course_cover" :alt="course.course_name" />
          <div v-else class="cover-fallback">{{ course.course_name }}</div>
        </div>
      </div>

      <el-tabs v-model="activeTab" class="detail-tabs">
        <el-tab-pane label="课程详情" name="detail">
          <div class="rich-content" v-html="course.course_specificss || '<p>暂无详细介绍</p>'"></div>
        </el-tab-pane>

        <el-tab-pane label="课程章节" name="chapters">
          <div v-if="lectures.length">
            <el-timeline>
              <el-timeline-item
                v-for="(chapter, idx) in lectures"
                :key="getChapterId(chapter) || idx"
              >
                <div class="chapter-card" @click="goLearn(chapter)">
                  <span class="chapter-num">第{{ idx + 1 }}章</span>
                  <span class="chapter-title">{{ getChapterTitle(chapter, idx) }}</span>
                  <el-icon color="var(--primary)"><VideoPlay /></el-icon>
                </div>
              </el-timeline-item>
            </el-timeline>
          </div>
          <el-empty v-else description="暂无章节" />
        </el-tab-pane>

        <el-tab-pane label="用户评价" name="comments">
          <CommentSection :source-table="'course_information'" :source-id="courseId" />
        </el-tab-pane>
      </el-tabs>
    </div>
    <el-empty v-else-if="!loading" description="课程不存在" />
  </div>
</template>

<script setup>
import { ref, onMounted, computed, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, View, Star, VideoPlay } from '@element-plus/icons-vue'
import { getCourseObj, getCourseSelectionList, addCourseSelection, incrementCourseHits } from '@/api/course'
import { getChapterList } from '@/api/teachingResource'
import { getCollectList, addCollect, delCollect } from '@/api/interact'
import { useUserStore } from '@/stores/user'
import CommentSection from '@/components/CommentSection.vue'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const courseId = computed(() => Number(route.params.id))

const course = ref(null)
const lectures = ref([])
const loading = ref(false)
const enrollLoading = ref(false)
const enrolled = ref(false)
const collected = ref(false)
const collectId = ref(null)
const activeTab = ref('detail')

function getChapterId(chapter) {
  return chapter?.chapter_id ?? chapter?.course_chapter_id ?? null
}

function getChapterTitle(chapter, index = 0) {
  return chapter?.chapter_title || chapter?.chapter_name || `第${index + 1}章`
}

// 加载课程数据的函数
async function loadCourseData() {
  loading.value = true
  try {
    const res = await getCourseObj({ course_information_id: courseId.value })
    course.value = res.result?.obj

    if (course.value) {
      try {
        const hitRes = await incrementCourseHits(courseId.value, userStore.isLoggedIn ? userStore.userId : null)
        const latestHits = hitRes?.result?.hits ?? hitRes?.data?.hits
        course.value.hits = Number(latestHits ?? course.value.hits ?? 0) + (latestHits == null ? 1 : 0)
      } catch {}
    }

    const chapterRes = await getChapterList(courseId.value)
    lectures.value = (chapterRes.result?.list || chapterRes.data || [])
      .slice()
      .sort((a, b) => Number(a.chapter_order || 0) - Number(b.chapter_order || 0))

    if (userStore.isLoggedIn) {
      const sid = userStore.userId ?? userStore.studentId
      const selRes = await getCourseSelectionList({
        source_id: courseId.value,
        source_user_id: sid ?? undefined,
        page: 1, limit: 1,
      })
      enrolled.value = (selRes.result?.count || 0) > 0

      const colRes = await getCollectList({
        source_table: 'course_information',
        source_id: courseId.value,
        user_id: userStore.userId,
        page: 1, limit: 1,
      })
      const colList = colRes.result?.list || []
      if (colList.length) {
        collected.value = true
        collectId.value = colList[0].collect_id
      }
    }
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  loadCourseData()
})

// 监听路由变化，当课程ID改变时重新加载数据
watch(() => courseId.value, () => {
  loadCourseData()
})

async function handleEnroll() {
  if (!userStore.isLoggedIn) { router.push('/login'); return }
  if (enrolled.value) {
    router.push(`/student/learn/${courseId.value}`)
    return
  }
  enrollLoading.value = true
  try {
    const studentUserId = userStore.userId ?? userStore.studentId
    const studentName =
      userStore.nickname ||
      userStore.userInfo?.username ||
      userStore.userInfo?.name ||
      ''
    if (studentUserId == null || studentUserId === '') {
      ElMessage.error('无法获取当前登录用户编号，请重新登录后再选课')
      return
    }
    await addCourseSelection({
      course_number: course.value.course_number,
      course_name: course.value.course_name,
      course_category: course.value.course_category,
      teacher_user: course.value.teacher_user,
      teachers_name: course.value.teachers_name,
      course_information_id: courseId.value,
      student_users: Number(studentUserId),
      student_name: studentName,
      source_table: 'course_information',
      source_id: courseId.value,
      source_user_id: Number(studentUserId),
      number_of_elective_courses: '1',
      create_by: Number(studentUserId),
    })
    enrolled.value = true
    ElMessage.success('选课成功！')
    router.push(`/student/learn/${courseId.value}`)
  } finally {
    enrollLoading.value = false
  }
}

async function toggleCollect() {
  if (!userStore.isLoggedIn) { router.push('/login'); return }
  if (collected.value) {
    await delCollect({ collect_id: collectId.value })
    collected.value = false
    collectId.value = null
    course.value.collect_len--
    ElMessage.success('已取消收藏')
  } else {
    const res = await addCollect({
      user_id: userStore.userId,
      source_table: 'course_information',
      source_id: courseId.value,
      title: course.value.course_name,
      img: course.value.course_cover,
    })
    collected.value = true
    collectId.value = res.result.collect_id
    course.value.collect_len = res.result.collect_len
    ElMessage.success('收藏成功')
  }
}

function goLearn(chapter) {
  if (!userStore.isLoggedIn) { router.push('/login'); return }
  if (!enrolled.value) { ElMessage.warning('请先选课'); return }
  const chapterId = getChapterId(chapter)
  router.push(`/student/learn/${courseId.value}${chapterId ? `?chapterId=${chapterId}` : ''}`)
}
</script>

<style lang="scss" scoped>
.course-detail {
  min-height: calc(100vh - 64px);
  background: var(--bg-base);
}
.detail-inner {
  max-width: 1200px;
  margin: 0 auto;
  padding: 32px 24px;
}
.detail-hero {
  display: flex;
  gap: 40px;
  align-items: flex-start;
  margin-bottom: 40px;
  .hero-info { flex: 1; }
  .hero-cover {
    width: 360px;
    flex-shrink: 0;
    border-radius: var(--radius-lg);
    overflow: hidden;
    box-shadow: var(--shadow-md);
    img { width: 100%; display: block; }
    .cover-fallback {
      height: 220px;
      background: linear-gradient(135deg, var(--primary), var(--primary-light));
      display: flex;
      align-items: center;
      justify-content: center;
      color: #fff;
      font-size: 20px;
      font-weight: 700;
    }
  }
}
.hero-tags { margin-bottom: 12px; }
.hero-title { font-size: 30px; font-weight: 800; color: var(--text-primary); margin-bottom: 12px; line-height: 1.3; }
.hero-intro { font-size: 15px; color: var(--text-secondary); line-height: 1.7; margin-bottom: 16px; }
.hero-meta {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
  margin-bottom: 24px;
  span { display: flex; align-items: center; gap: 4px; font-size: 14px; color: var(--text-muted); }
}
.hero-actions { display: flex; gap: 12px; }
.detail-tabs { background: #fff; padding: 0 24px; border-radius: var(--radius-lg); }
.rich-content { padding: 20px 0; line-height: 1.8; color: var(--text-secondary); }
.chapter-card {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px 16px;
  background: var(--bg-base);
  border-radius: var(--radius-sm);
  cursor: pointer;
  transition: var(--transition);
  &:hover { background: rgba(59,91,219,0.06); }
  .chapter-num { font-size: 12px; color: var(--text-muted); min-width: 40px; }
  .chapter-title { flex: 1; font-size: 14px; font-weight: 500; color: var(--text-primary); }
}
</style>
