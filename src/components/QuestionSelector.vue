<template>
  <el-dialog
    v-model="visible"
    title="添加题目"
    width="700px"
  >
    <!-- 筛选条件 -->
    <div class="filters">
      <el-select
        v-model="filters.subject_id"
        placeholder="选择科目"
        clearable
        @change="fetchQuestions"
      >
        <el-option
          v-for="subject in subjects"
          :key="subject.subject_id"
          :label="subject.subject_name"
          :value="subject.subject_id"
        />
      </el-select>

      <el-select
        v-model="filters.question_type"
        placeholder="选择题型"
        clearable
        @change="fetchQuestions"
      >
        <el-option label="单选题" value="1" />
        <el-option label="多选题" value="2" />
        <el-option label="判断题" value="3" />
        <el-option label="简答题" value="4" />
        <el-option label="填空题" value="5" />
      </el-select>
    </div>

    <!-- 题目列表 -->
    <el-table
      :data="questionList"
      stripe
      style="width: 100%"
      v-loading="loading"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="50" />
      <el-table-column prop="question_title" label="题目" show-overflow-tooltip />
      <el-table-column label="题型" width="100">
        <template #default="{ row }">
          {{ getQuestionTypeName(row.question_type) }}
        </template>
      </el-table-column>
      <el-table-column prop="question_score" label="分值" width="80" />
    </el-table>

    <!-- 分页 -->
    <div class="pagination">
      <el-pagination
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :page-sizes="[10, 20, 50]"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        @change="fetchQuestions"
      />
    </div>

    <template #footer>
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" @click="handleConfirm">确定</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive, computed, onMounted, watch } from 'vue'
import { ElMessage } from 'element-plus'
import { getQuestionList } from '@/api/question'
import { getSubjectList } from '@/api/subject'

const props = defineProps({
  modelValue: Boolean,
  subjects: Array,
  examId: [String, Number],
})

const emit = defineEmits(['update:modelValue', 'add'])

const visible = computed({
  get: () => props.modelValue,
  set: (val) => emit('update:modelValue', val),
})

const loading = ref(false)
const questionList = ref([])
const selectedQuestions = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const filters = reactive({
  subject_id: null,
  question_type: null,
})

const questionTypeMap = {
  '1': '单选题',
  '2': '多选题',
  '3': '判断题',
  '4': '简答题',
  '5': '填空题',
}

function getQuestionTypeName(type) {
  return questionTypeMap[type] || '未知'
}

// 获取题目列表
async function fetchQuestions() {
  loading.value = true
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value,
      ...filters,
    }
    const res = await getQuestionList(params)
    questionList.value = res.data || []
    total.value = res.total || 0
  } catch (error) {
    console.error('获取题目列表失败:', error)
  } finally {
    loading.value = false
  }
}

// 选择变化
function handleSelectionChange(selection) {
  selectedQuestions.value = selection
}

// 确定添加
function handleConfirm() {
  if (!selectedQuestions.value.length) {
    ElMessage.warning('请至少选择一道题目')
    return
  }

  emit('add', selectedQuestions.value)
  visible.value = false
}

watch(visible, (val) => {
  if (!val) {
    selectedQuestions.value = []
    return
  }
  currentPage.value = 1
  selectedQuestions.value = []
  fetchQuestions()
})

watch(
  () => props.subjects,
  (list) => {
    if (filters.subject_id) return
    if (Array.isArray(list) && list.length === 1) {
      filters.subject_id = list[0].subject_id
      fetchQuestions()
    }
  },
  { immediate: true },
)

// 初始化
onMounted(() => {
  if (!props.modelValue) return
  fetchQuestions()
})
</script>

<style scoped lang="scss">
.filters {
  display: flex;
  gap: 10px;
  margin-bottom: 20px;

  :deep(.el-select) {
    width: 150px;
  }
}

.pagination {
  display: flex;
  justify-content: flex-end;
  margin-top: 20px;
}
</style>
