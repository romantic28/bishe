<template>
  <div class="page-container">
    <div class="page-header"><h2>学习资料</h2></div>
    <el-table :data="resources" v-loading="loading" stripe>
      <el-table-column prop="resource_title" label="资料名称" />
      <el-table-column prop="course_name" label="所属课程" width="200" />
      <el-table-column prop="resource_category" label="类别" width="120" />
      <el-table-column prop="teachers_name" label="上传教师" width="120" />
      <el-table-column label="操作" width="100">
        <template #default="{ row }">
          <el-button
            v-if="row.resource_file"
            type="primary"
            link
            :icon="Download"
            @click="download(row)"
          >下载</el-button>
          <span v-else style="color:var(--text-muted);font-size:13px">暂无文件</span>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination
      v-model:current-page="page"
      :page-size="pageSize"
      :total="total"
      layout="prev, pager, next"
      background
      style="margin-top:16px;justify-content:center;display:flex"
      @current-change="load"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { Download } from '@element-plus/icons-vue'
import { getTeachingResourceList } from '@/api/learn'
import { getCourseSelectionList } from '@/api/course'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const resources = ref([])
const loading = ref(false)
const page = ref(1)
const pageSize = 15
const total = ref(0)

async function load() {
  loading.value = true
  try {
    const res = await getTeachingResourceList({
      student_users: userStore.userId,
      page: page.value,
      limit: pageSize,
    })
    resources.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally {
    loading.value = false
  }
}

function download(row) {
  if (row.resource_file) window.open(row.resource_file, '_blank')
}

onMounted(load)
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 20px; h2 { font-size: 22px; font-weight: 700; } }
</style>
