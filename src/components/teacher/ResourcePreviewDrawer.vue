<template>
  <el-drawer
    v-model="visible"
    :title="resource?.resource_title || '资源预览'"
    size="50%"
    direction="rtl"
    destroy-on-close
    @close="handleClose"
  >
    <div class="preview-body" v-if="resource">
      <!-- 视频 -->
      <template v-if="resource.resource_type === 'video'">
        <video
          class="preview-video"
          :src="fullUrl(resource.resource_file)"
          controls
          controlslist="nodownload"
        />
      </template>

      <!-- 音频 -->
      <template v-else-if="resource.resource_type === 'audio'">
        <div class="preview-audio-wrap">
          <div class="audio-icon">🎵</div>
          <p class="audio-title">{{ resource.resource_title }}</p>
          <audio :src="fullUrl(resource.resource_file)" controls class="preview-audio" />
        </div>
      </template>

      <!-- 图片 -->
      <template v-else-if="resource.resource_type === 'image'">
        <img :src="fullUrl(resource.resource_file)" class="preview-image" />
      </template>

      <!-- 文档 -->
      <template v-else-if="resource.resource_type === 'document'">
        <template v-if="isPdf">
          <iframe :src="fullUrl(resource.resource_file)" class="preview-iframe" />
        </template>
        <template v-else>
          <div class="preview-unsupported">
            <el-icon :size="64" color="#909399"><Document /></el-icon>
            <p>该文档格式暂不支持在线预览</p>
            <el-button type="primary" @click="download">下载文件</el-button>
          </div>
        </template>
      </template>

      <!-- 其他 -->
      <template v-else>
        <div class="preview-unsupported">
          <el-icon :size="64" color="#909399"><Files /></el-icon>
          <p>暂不支持该类型的在线预览</p>
          <el-button type="primary" @click="download">下载文件</el-button>
        </div>
      </template>

      <!-- 资源信息 -->
      <div class="preview-meta">
        <el-descriptions :column="2" border size="small">
          <el-descriptions-item label="类型">
            <el-tag :type="typeTagMap[resource.resource_type]?.color" size="small">
              {{ typeTagMap[resource.resource_type]?.label || resource.resource_type }}
            </el-tag>
          </el-descriptions-item>
          <el-descriptions-item label="状态">
            <el-tag :type="resource.status === 'published' ? 'success' : 'warning'" size="small">
              {{ resource.status === 'published' ? '已发布' : '草稿' }}
            </el-tag>
          </el-descriptions-item>
          <el-descriptions-item label="点击数">{{ resource.hits ?? 0 }}</el-descriptions-item>
          <el-descriptions-item label="文件大小">{{ formatSize(resource.file_size) }}</el-descriptions-item>
          <el-descriptions-item label="时长" v-if="resource.duration">
            {{ formatDuration(resource.duration) }}
          </el-descriptions-item>
          <el-descriptions-item label="上传时间">{{ resource.create_time }}</el-descriptions-item>
          <el-descriptions-item label="描述" :span="2">{{ resource.resource_description || '暂无描述' }}</el-descriptions-item>
        </el-descriptions>
      </div>
    </div>
  </el-drawer>
</template>

<script setup>
import { ref, computed, watch } from 'vue'
import { Document, Files } from '@element-plus/icons-vue'
import { addHits } from '@/api/teachingResource'

const props = defineProps({
  modelValue: Boolean,
  resource: { type: Object, default: null },
})
const emit = defineEmits(['update:modelValue'])

const visible = ref(false)

const typeTagMap = {
  video:    { label: '视频', color: 'danger' },
  document: { label: '文档', color: 'primary' },
  audio:    { label: '音频', color: 'success' },
  image:    { label: '图片', color: 'warning' },
}

const BASE_URL = 'http://localhost:5003'

function fullUrl(path) {
  if (!path) return ''
  if (path.startsWith('http')) return path
  return BASE_URL + path
}

const isPdf = computed(() => {
  const file = props.resource?.resource_file || ''
  return file.toLowerCase().endsWith('.pdf')
})

watch(
  () => props.modelValue,
  (val) => {
    visible.value = val
    if (val && props.resource?.teaching_resources_id) {
      addHits(props.resource.teaching_resources_id).catch(() => {})
    }
  }
)

watch(visible, (val) => emit('update:modelValue', val))

function handleClose() {
  emit('update:modelValue', false)
}

function download() {
  if (!props.resource?.resource_file) return
  const a = document.createElement('a')
  a.href = fullUrl(props.resource.resource_file)
  a.download = props.resource.resource_title || 'download'
  a.click()
}

function formatSize(bytes) {
  if (!bytes) return '-'
  if (bytes >= 1024 * 1024) return (bytes / 1024 / 1024).toFixed(1) + ' MB'
  if (bytes >= 1024) return (bytes / 1024).toFixed(0) + ' KB'
  return bytes + ' B'
}

function formatDuration(seconds) {
  if (!seconds) return '-'
  const m = Math.floor(seconds / 60)
  const s = seconds % 60
  return `${m}分${s}秒`
}
</script>

<style lang="scss" scoped>
.preview-body {
  display: flex;
  flex-direction: column;
  gap: 20px;
  height: 100%;
}
.preview-video {
  width: 100%;
  max-height: 360px;
  border-radius: 8px;
  background: #000;
}
.preview-audio-wrap {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 32px;
  background: var(--el-fill-color-light);
  border-radius: 12px;
  gap: 12px;
  .audio-icon { font-size: 56px; }
  .audio-title { font-size: 16px; font-weight: 600; color: var(--el-text-color-primary); }
  .preview-audio { width: 100%; }
}
.preview-image {
  width: 100%;
  max-height: 500px;
  object-fit: contain;
  border-radius: 8px;
  border: 1px solid var(--el-border-color);
}
.preview-iframe {
  width: 100%;
  height: 500px;
  border: none;
  border-radius: 8px;
}
.preview-unsupported {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  padding: 48px;
  background: var(--el-fill-color-light);
  border-radius: 12px;
  p { color: var(--el-text-color-secondary); font-size: 14px; }
}
.preview-meta { margin-top: 8px; }
</style>
