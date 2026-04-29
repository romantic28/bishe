<template>
  <el-dialog
    v-model="visible"
    :title="props.question ? '编辑题目' : '新增题目'"
    width="700px"
    @close="resetForm"
  >
    <el-form
      ref="formRef"
      :model="formData"
      :rules="rules"
      label-width="100px"
    >
      <el-form-item label="科目" prop="subject_id">
        <el-select v-model="formData.subject_id" placeholder="请选择科目">
          <el-option
            v-for="subject in subjects"
            :key="subject.subject_id"
            :label="subject.subject_name"
            :value="subject.subject_id"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="题型" prop="question_type">
        <el-select v-model="formData.question_type" placeholder="请选择题型" @change="handleTypeChange">
          <el-option label="单选题" value="1" />
          <el-option label="多选题" value="2" />
          <el-option label="判断题" value="3" />
          <el-option label="简答题" value="4" />
          <el-option label="填空题" value="5" />
        </el-select>
      </el-form-item>

      <el-form-item label="题目" prop="question_title">
        <el-input
          v-model="formData.question_title"
          type="textarea"
          :rows="3"
          placeholder="请输入题目内容"
        />
      </el-form-item>

      <!-- 选项（单选、多选、判断） -->
      <div v-if="['1', '2', '3'].includes(formData.question_type)">
        <el-form-item label="选项">
          <div class="options-container">
            <div v-for="optionKey in optionKeys" :key="optionKey" class="option-item">
              <span class="option-label">{{ optionKey }}.</span>
              <el-input
                v-model="formData.question_item[optionKey]"
                placeholder="请输入选项内容"
              />
              <el-button
                v-if="optionKeys.length > 2"
                link
                type="danger"
                @click="removeOption(optionKey)"
              >
                删除
              </el-button>
            </div>
            <el-button
              v-if="optionKeys.length < 5"
              link
              type="primary"
              @click="addOption"
            >
              + 添加选项
            </el-button>
          </div>
        </el-form-item>

        <el-form-item label="正确答案" prop="question_answer">
          <el-input
            v-model="formData.question_answer"
            placeholder="如：A 或 A,B"
          />
        </el-form-item>
      </div>

      <!-- 简答题 / 填空题 -->
      <div v-if="['4', '5'].includes(formData.question_type)">
        <el-form-item label="参考答案" prop="question_answer">
          <el-input
            v-model="formData.question_answer"
            type="textarea"
            :rows="3"
            placeholder="请输入参考答案"
          />
        </el-form-item>
      </div>

      <el-form-item label="分值" prop="question_score">
        <el-input-number
          v-model="formData.question_score"
          :min="0.5"
          :step="0.5"
          placeholder="请输入分值"
        />
      </el-form-item>

      <el-form-item label="解析" prop="question_analysis">
        <el-input
          v-model="formData.question_analysis"
          type="textarea"
          :rows="3"
          placeholder="请输入题目解析"
        />
      </el-form-item>
    </el-form>

    <template #footer>
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" @click="handleSave">保存</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive, computed, watch } from 'vue'

const props = defineProps({
  modelValue: Boolean,
  question: Object,
  subjects: Array,
})

const emit = defineEmits(['update:modelValue', 'save'])

const visible = computed({
  get: () => props.modelValue,
  set: (val) => emit('update:modelValue', val),
})

const formRef = ref(null)
const formData = reactive({
  subject_id: null,
  question_type: '1',
  question_title: '',
  question_item: { A: '', B: '', C: '', D: '' },
  question_answer: '',
  question_score: 1,
  question_analysis: '',
})

const optionKeys = computed(() => Object.keys(formData.question_item))

function resolveSubjectId(question) {
  if (!question) return null
  return question.subject_id ?? props.subjects?.find((s) => s.subject_name === question.subject_name)?.subject_id ?? null
}

function applyQuestionToForm(newVal) {
  if (!newVal) {
    formData.subject_id = null
    formData.question_type = '1'
    formData.question_title = ''
    formData.question_item = { A: '', B: '', C: '', D: '' }
    formData.question_answer = ''
    formData.question_score = 1
    formData.question_analysis = ''
    return
  }

  formData.subject_id = resolveSubjectId(newVal)
  formData.question_type = String(newVal.question_type ?? newVal.type ?? '1')
  formData.question_title = newVal.question_title ?? newVal.title ?? ''
  formData.question_answer = newVal.question_answer ?? newVal.answer ?? ''
  formData.question_score = newVal.question_score ?? newVal.score ?? 1
  formData.question_analysis = newVal.question_analysis ?? newVal.analysis ?? ''
  formData.question_item = parseQuestionItem(newVal.question_item ?? newVal.item)
}

const rules = {
  subject_id: [{ required: true, message: '请选择科目', trigger: 'change' }],
  question_type: [{ required: true, message: '请选择题型', trigger: 'change' }],
  question_title: [{ required: true, message: '请输入题目', trigger: 'blur' }],
  question_answer: [{ required: true, message: '请输入答案', trigger: 'blur' }],
  question_score: [{ required: true, message: '请输入分值', trigger: 'blur' }],
}

watch(
  () => props.question,
  (newVal) => {
    applyQuestionToForm(newVal)
  },
  { immediate: true },
)

watch(
  () => props.subjects,
  (list) => {
    if (!Array.isArray(list) || !list.length) return
    if (props.question) {
      const nextSubjectId = resolveSubjectId(props.question)
      if (nextSubjectId != null) {
        formData.subject_id = nextSubjectId
      }
      return
    }
    if (formData.subject_id == null && list.length === 1) {
      formData.subject_id = list[0].subject_id
    }
  },
  { immediate: true, deep: true },
)

function parseQuestionItem(rawItem) {
  if (!rawItem) return { A: '', B: '', C: '', D: '' }
  if (typeof rawItem === 'object') return rawItem

  try {
    const parsed = JSON.parse(rawItem)
    if (parsed && typeof parsed === 'object') return parsed
  } catch {
    // ignore
  }

  const result = {}
  const lines = String(rawItem)
    .split(/\r?\n|\\n/)
    .map((s) => s.trim())
    .filter(Boolean)

  lines.forEach((line, index) => {
    const matched = line.match(/^([A-Za-z]|\d+)[\.、]\s*(.+)$/)
    if (matched) {
      const rawKey = matched[1]
      const key = /^\d+$/.test(rawKey)
        ? String.fromCharCode(65 + Number(rawKey))
        : rawKey.toUpperCase()
      result[key] = matched[2]
    } else {
      const key = String.fromCharCode(65 + index)
      result[key] = line
    }
  })

  return Object.keys(result).length ? result : { A: '', B: '', C: '', D: '' }
}

function handleTypeChange() {
  if (['1', '2', '3'].includes(formData.question_type)) {
    formData.question_item = { A: '', B: '', C: '', D: '' }
  }
  formData.question_answer = ''
}

function addOption() {
  const nextKey = String.fromCharCode(65 + optionKeys.value.length)
  formData.question_item[nextKey] = ''
}

function removeOption(key) {
  delete formData.question_item[key]
}

function resetForm() {
  formData.subject_id = null
  formData.question_type = '1'
  formData.question_title = ''
  formData.question_item = { A: '', B: '', C: '', D: '' }
  formData.question_answer = ''
  formData.question_score = 1
  formData.question_analysis = ''
  formRef.value?.clearValidate()
}

async function handleSave() {
  if (!formRef.value) return
  await formRef.value.validate()

  const data = {
    ...formData,
    question_item: JSON.stringify(formData.question_item),
  }

  emit('save', data)
}
</script>

<style scoped lang="scss">
.options-container {
  display: flex;
  flex-direction: column;
  gap: 10px;

  .option-item {
    display: flex;
    align-items: center;
    gap: 10px;

    .option-label {
      min-width: 30px;
      font-weight: bold;
    }

    :deep(.el-input) {
      flex: 1;
    }
  }
}
</style>
