<template>
  <div class="course-list-page">
    <!-- 筛选栏 -->
    <div class="filter-bar">
      <div class="filter-inner">
        <div class="filter-row">
          <span class="filter-label">分类：</span>
          <div class="filter-tags">
            <span
              class="filter-tag"
              :class="{ active: !filters.course_category }"
              @click="filters.course_category = ''"
            >全部</span>
            <span
              v-for="cat in categories"
              :key="cat.course_class_nameification_id"
              class="filter-tag"
              :class="{ active: filters.course_category === cat.course_category }"
              @click="filters.course_category = cat.course_category"
            >{{ cat.course_category }}</span>
          </div>
        </div>
        <div class="filter-row">
          <span class="filter-label">难度：</span>
          <div class="filter-tags">
            <span
              v-for="lvl in difficultyLevels"
              :key="lvl.val"
              class="filter-tag"
              :class="{ active: filters.difficulty_level === lvl.val }"
              @click="filters.difficulty_level = lvl.val"
            >{{ lvl.label }}</span>
          </div>
        </div>
        <div class="filter-row">
          <span class="filter-label">排序：</span>
          <div class="filter-tags">
            <span
              v-for="s in sortOptions"
              :key="s.val"
              class="filter-tag"
              :class="{ active: filters.sort === s.val }"
              @click="filters.sort = s.val"
            >{{ s.label }}</span>
          </div>
        </div>
        <el-input
          v-model="filters.keyword"
          placeholder="搜索课程名称..."
          :prefix-icon="Search"
          clearable
          style="max-width: 280px; margin-top: 8px;"
          @clear="loadCourses"
          @keyup.enter="loadCourses"
        />
      </div>
    </div>

    <!-- 课程网格 -->
    <div class="list-body">
      <div v-loading="loading" class="course-grid">
        <CourseCard
          v-for="course in courses"
          :key="course.course_information_id"
          :course="course"
          @click="router.push(`/courses/${course.course_information_id}`)"
        />
        <el-empty v-if="!loading && !courses.length" description="暂无课程" style="grid-column:1/-1" />
      </div>
      <div class="pagination-wrap">
        <el-pagination
          v-model:current-page="page"
          v-model:page-size="pageSize"
          :total="total"
          :page-sizes="[12, 24, 48]"
          layout="total, sizes, prev, pager, next"
          background
          @change="loadCourses"
        />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, watch, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { Search } from '@element-plus/icons-vue'
import { getCourseList } from '@/api/course'
import { getCategoryList } from '@/api/course'
import CourseCard from '@/components/CourseCard.vue'

const router = useRouter()
const route = useRoute()

const courses = ref([])
const categories = ref([])
const loading = ref(false)
const total = ref(0)
const page = ref(1)
const pageSize = ref(12)

const difficultyLevels = [
  { val: '', label: '全部' },
  { val: '入门', label: '入门' },
  { val: '初级', label: '初级' },
  { val: '中级', label: '中级' },
  { val: '高级', label: '高级' },
]

const sortOptions = [
  { val: 'hits', label: '最热门' },
  { val: 'create_time', label: '最新' },
  { val: 'praise_len', label: '最多点赞' },
]

const filters = reactive({
  course_category: route.query.category || '',
  difficulty_level: '',
  sort: 'hits',
  keyword: '',
})

async function loadCourses() {
  loading.value = true
  try {
    const params = {
      page: page.value,
      limit: pageSize.value,
      examine_state: '已通过',
      sort: filters.sort,
      order: 'desc',
    }
    if (filters.course_category) params.course_category = filters.course_category
    if (filters.difficulty_level) params.difficulty_level = filters.difficulty_level
    if (filters.keyword) params.course_name = filters.keyword
    const res = await getCourseList(params)
    courses.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally {
    loading.value = false
  }
}

onMounted(async () => {
  const catRes = await getCategoryList({ page: 1, limit: 50 })
  categories.value = catRes.result?.list || []
  loadCourses()
})

watch(filters, () => { page.value = 1; loadCourses() })
</script>

<style lang="scss" scoped>
.course-list-page {
  min-height: calc(100vh - 64px);
  background: var(--bg-base);
}

.filter-bar {
  background: #fff;
  border-bottom: 1px solid var(--border-color);
  padding: 20px 0;
  .filter-inner {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 24px;
  }
}

.filter-row {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 10px;
  flex-wrap: wrap;
  .filter-label {
    font-size: 14px;
    color: var(--text-muted);
    white-space: nowrap;
    min-width: 44px;
  }
}

.filter-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  .filter-tag {
    padding: 4px 14px;
    border-radius: 20px;
    font-size: 13px;
    cursor: pointer;
    border: 1px solid var(--border-color);
    color: var(--text-secondary);
    transition: var(--transition);
    &:hover { border-color: var(--primary); color: var(--primary); }
    &.active {
      background: var(--primary);
      border-color: var(--primary);
      color: #fff;
    }
  }
}

.list-body {
  max-width: 1200px;
  margin: 0 auto;
  padding: 32px 24px;
}

.course-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
  gap: 20px;
  min-height: 200px;
}

.pagination-wrap {
  display: flex;
  justify-content: center;
  margin-top: 40px;
}
</style>
