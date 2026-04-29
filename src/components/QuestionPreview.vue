<template>
  <el-dialog
    v-model="visible"
    title="题目预览"
    width="600px"
  >
    <div v-if="question" class="preview-container">
      <div class="question-header">
        <span class="question-type">{{ getQuestionTypeName(question.question_type) }}</span>
        <span class="question-score">{{ question.question_score }}分</span>
      </div>

      <div class="question-title">{{ question.question_title }}</div>

      <!-- 选项显示 -->
      <div v-if="['1', '2', '3'].includes(String(question.question_type))" class="options">
        <div v-for="(value, key) in parsedItems" :key="key" class="option">
          <span class="option-key">{{ key }}.</span>
          <span class="option-value">{{ value }}</span>
        </div>
      </div>

      <div class="answer-section">
        <div class="label">正确答案：</div>
        <div class="content">{{ question.question_answer }}</div>
      </div>

      <div v-if="question.question_analysis" class="analysis-section">
        <div class="label">题目解析：</div>
        <div class="content">{{ question.question_analysis }}</div>
      </div>
    </div>
  </el-dialog>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  modelValue: Boolean,
  question: Object,
})

const emit = defineEmits(['update:modelValue'])

const visible = computed({
  get: () => props.modelValue,
  set: (val) => emit('update:modelValue', val),
})

const questionTypeMap = {
  '1': '单选题',
  '2': '多选题',
  '3': '判断题',
  '4': '简答题',
  '5': '填空题',
}

const parsedItems = computed(() => {
  if (!props.question?.question_item) return {}
  try {
    const items = typeof props.question.question_item === 'string'
      ? JSON.parse(props.question.question_item)
      : props.question.question_item
    return items
  } catch {
    return {}
  }
})

function getQuestionTypeName(type) {
  return questionTypeMap[type] || '未知'
}
</script>

<style scoped lang="scss">
.preview-container {
  padding: 20px;

  .question-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
    padding-bottom: 10px;
    border-bottom: 1px solid #eee;

    .question-type {
      display: inline-block;
      padding: 4px 12px;
      background-color: #f0f9ff;
      color: #0ea5e9;
      border-radius: 4px;
      font-size: 12px;
      font-weight: bold;
    }

    .question-score {
      color: #666;
      font-weight: bold;
    }
  }

  .question-title {
    font-size: 16px;
    font-weight: bold;
    margin-bottom: 20px;
    line-height: 1.6;
  }

  .options {
    margin-bottom: 20px;
    padding: 15px;
    background-color: #f9f9f9;
    border-radius: 4px;

    .option {
      display: flex;
      margin-bottom: 10px;

      &:last-child {
        margin-bottom: 0;
      }

      .option-key {
        min-width: 30px;
        font-weight: bold;
        color: #333;
      }

      .option-value {
        flex: 1;
        color: #666;
      }
    }
  }

  .answer-section,
  .analysis-section {
    margin-bottom: 15px;

    .label {
      font-weight: bold;
      color: #333;
      margin-bottom: 8px;
    }

    .content {
      padding: 10px;
      background-color: #f9f9f9;
      border-left: 3px solid #0ea5e9;
      border-radius: 2px;
      color: #666;
      line-height: 1.6;
    }
  }
}
</style>
