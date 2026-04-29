<template>
  <div class="home">
    <!-- Banner 轮播 -->
    <section class="banner-section">
      <el-carousel height="420px" :interval="4000" arrow="always">
        <el-carousel-item v-for="slide in slides" :key="slide.slides_id">
          <div
            class="banner-item"
            :style="slide.picture ? `background-image:url(${slide.picture})` : ''"
          >
            <div class="banner-overlay">
              <h2 class="banner-title">{{ slide.title }}</h2>
              <el-button v-if="slide.url" type="primary" size="large" @click="router.push(slide.url)">
                立即探索
              </el-button>
            </div>
          </div>
        </el-carousel-item>
        <el-carousel-item v-if="!slides.length">
          <div class="banner-item banner-default">
            <div class="banner-overlay">
              <h2 class="banner-title">欢迎来到学智云</h2>
              <p class="banner-sub">探索知识，成就未来</p>
              <el-button type="primary" size="large" @click="router.push('/courses')">开始学习</el-button>
            </div>
          </div>
        </el-carousel-item>
      </el-carousel>
    </section>

    <div class="home-body">
      <!-- 公告栏 -->
      <section class="notice-bar" v-if="notices.length">
        <el-icon class="notice-icon"><Bell /></el-icon>
        <el-carousel height="28px" direction="vertical" :autoplay="true" :interval="3000" indicator-position="none" arrow="never" class="notice-carousel">
          <el-carousel-item v-for="n in notices" :key="n.notice_id">
            <span class="notice-text">{{ n.title }}</span>
          </el-carousel-item>
        </el-carousel>
      </section>

      <!-- 课程分类导航 -->
      <section class="section">
        <div class="section-header">
          <h2 class="section-title">课程分类</h2>
          <router-link to="/courses" class="section-more">查看全部 →</router-link>
        </div>
        <div class="category-grid">
          <div
            v-for="cat in categories"
            :key="cat.course_class_nameification_id"
            class="category-card"
            @click="router.push(`/courses?category=${cat.course_category}`)"
          >
            <span class="cat-icon">{{ catIcons[cat.course_category] || '📖' }}</span>
            <span class="cat-name">{{ cat.course_category }}</span>
          </div>
        </div>
      </section>

      <!-- 热门课程 -->
      <section class="section">
        <div class="section-header">
          <h2 class="section-title">热门课程</h2>
          <router-link to="/courses" class="section-more">查看全部 →</router-link>
        </div>
        <div v-loading="courseLoading" class="course-grid">
          <CourseCard
            v-for="course in hotCourses"
            :key="course.course_information_id"
            :course="course"
            @click="handleCourseClick(course.course_information_id)"
          />
        </div>
      </section>

      <!-- 个性化推荐（已登录） -->
      <section class="section" v-if="userStore.isLoggedIn && recCourses.length">
        <div class="section-header">
          <h2 class="section-title">为你推荐</h2>
        </div>
        <div class="course-grid">
          <CourseCard
            v-for="course in recCourses"
            :key="course.course_information_id"
            :course="course"
            @click="handleCourseClick(course.course_information_id)"
          />
        </div>
      </section>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { Bell } from '@element-plus/icons-vue'
import { getSlidesList, getNoticeList } from '@/api/notice'
import { getCourseList, getCategoryList, getHitsCourseList, incrementCourseHits } from '@/api/course'
import { useUserStore } from '@/stores/user'
import CourseCard from '@/components/CourseCard.vue'

const router = useRouter()
const userStore = useUserStore()

const slides = ref([])
const notices = ref([])
const categories = ref([])
const hotCourses = ref([])
const recCourses = ref([])
const courseLoading = ref(false)

const catIcons = {
  // 图中现有分类
  '人文社科': '📚',
  '职业技能': '🛠️',
  '设计创意': '🎨',
  '商业管理': '💼',
  '音乐艺术': '🎵',
  '中小学教育': '🎒',
  '生活兴趣': '🎉',
  '健康养生': '🧘',
  '科学技术': '🔬',
  '语言学习': '🌏',
  '考试认证': '📝',
  '编程开发': '💻',
  // 兼容你原有的简写映射
  '编程': '💻',
  '语言': '🌏',
  '设计': '🎨',
  '考研': '📝',
  '数学': '📐',
  '英语': '🔤',
  '物理': '⚗️',
  '音乐': '🎵',
}

// 处理课程点击
const handleCourseClick = async (courseId) => {
  // 尝试增加点击数（非关键功能，失败不影响用户体验）
  incrementCourseHits(courseId, userStore.isLoggedIn ? userStore.userId : null).catch(() => {
    // 静默失败，不影响用户正常导航
  })
  // 导航到课程详情页
  router.push(`/courses/${courseId}`)
}

onMounted(async () => {
  // 并行加载
  const [slidesRes, noticesRes, catsRes] = await Promise.allSettled([
    getSlidesList({ page: 1, limit: 5 }),
    getNoticeList({ page: 1, limit: 5 }),
    getCategoryList({ page: 1, limit: 20 }),
  ])
  if (slidesRes.status === 'fulfilled') slides.value = slidesRes.value.result?.list || []
  if (noticesRes.status === 'fulfilled') notices.value = noticesRes.value.result?.list || []
  if (catsRes.status === 'fulfilled') categories.value = catsRes.value.result?.list || []

  courseLoading.value = true
  try {
    const courseRequests = [
      getCourseList({ page: 1, limit: 8, examine_state: '已通过', sort: 'hits', order: 'desc' }),
    ]
    if (userStore.isLoggedIn) {
      courseRequests.push(getHitsCourseList({ user_id: userStore.userId, examine_state: '已通过' }))
    }

    const [hotRes, recRes] = await Promise.allSettled(courseRequests)
    if (hotRes?.status === 'fulfilled') hotCourses.value = hotRes.value.result?.list || []
    if (recRes?.status === 'fulfilled') recCourses.value = (recRes.value.result?.list || []).slice(0, 4)
  } finally {
    courseLoading.value = false
  }
})
</script>

<style lang="scss" scoped>
.home { background: var(--bg-base); }

.banner-section {
  :deep(.el-carousel__item) { border-radius: 0; }
}

.banner-item {
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, #1a1a2e 0%, #0f3460 100%);
  background-size: cover;
  background-position: center;
  display: flex;
  align-items: center;
  justify-content: center;
}

.banner-default { background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%); }

.banner-overlay {
  text-align: center;
  color: #fff;
  padding: 24px;
  .banner-title { font-size: 42px; font-weight: 800; margin-bottom: 16px; letter-spacing: 2px; }
  .banner-sub { font-size: 18px; color: rgba(255,255,255,0.75); margin-bottom: 24px; }
}

.home-body {
  max-width: 1200px;
  margin: 0 auto;
  padding: 32px 24px;
}

.notice-bar {
  display: flex;
  align-items: center;
  gap: 12px;
  background: #fff;
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 10px 20px;
  margin-bottom: 32px;
  .notice-icon { color: var(--accent); font-size: 18px; flex-shrink: 0; }
  .notice-carousel { flex: 1; }
  .notice-text { font-size: 14px; color: var(--text-secondary); line-height: 28px; }
}

.section {
  margin-bottom: 48px;
  .section-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 20px;
  }
  .section-title {
    font-size: 22px;
    font-weight: 700;
    color: var(--text-primary);
    position: relative;
    padding-left: 14px;
    &::before {
      content: '';
      position: absolute;
      left: 0;
      top: 4px;
      bottom: 4px;
      width: 4px;
      background: var(--primary);
      border-radius: 2px;
    }
  }
  .section-more {
    font-size: 14px;
    color: var(--primary);
    text-decoration: none;
    &:hover { text-decoration: underline; }
  }
}

.category-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(120px, 1fr));
  gap: 16px;
}

.category-card {
  background: #fff;
  border-radius: var(--radius-md);
  padding: 20px 12px;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 10px;
  cursor: pointer;
  border: 1px solid var(--border-color);
  transition: var(--transition);
  &:hover {
    border-color: var(--primary);
    box-shadow: var(--shadow-md);
    transform: translateY(-2px);
  }
  .cat-icon { font-size: 32px; }
  .cat-name { font-size: 14px; font-weight: 500; color: var(--text-secondary); }
}

.course-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
  gap: 20px;
}
</style>
