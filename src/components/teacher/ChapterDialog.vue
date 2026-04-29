<template>
  <el-dialog
    v-model="visible"
    :title="isEdit ? '编辑章节' : '新增章节'"
    width="460px"
    destroy-on-close
    @close="handleClose"
  >
    <el-form ref="formRef" :model="form" :rules="rules" label-width="80px">
      <el-form-item label="章节名称" prop="chapter_name">
        <el-input v-model="form.chapter_name" placeholder="例如：第一章 基础概念" />
      </el-form-item>
      <el-form-item label="章节编号">
        <el-input v-model="form.chapter_number" placeholder="例如：CH01（可选）" />
      </el-form-item>
      <el-form-item label="排序">
        <el-input-number v-model="form.chapter_order" :min="0" :max="999" style="width:100%" />
      </el-form-item>
      <el-form-item label="描述">
        <el-input
          v-model="form.chapter_description"
          type="textarea"
          :rows="3"
          placeholder="章节描述（可选）"
        />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" :loading="saving" @click="submit">确认</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { ElMessage } from 'element-plus'
import { addChapter, setChapter } from '@/api/teachingResource'

const props = defineProps({
  modelValue: Boolean,
  courseId: { type: [Number, String], default: null },
  editData: { type: Object, default: null },
})
const emit = defineEmits(['update:modelValue', 'success'])

const visible = ref(false)
const saving = ref(false)
const formRef = ref(null)
const isEdit = ref(false)

const form = reactive({
  chapter_name: '',
  chapter_number: '',
  chapter_order: 1,
  chapter_description: '',
})

const rules = {
  chapter_name: [{ required: true, message: '请输入章节名称', trigger: 'blur' }],
}

watch(
  () => props.modelValue,
  (val) => {
    visible.value = val
    if (val) {
      if (props.editData) {
        isEdit.value = true
        Object.assign(form, {
          chapter_name: props.editData.chapter_name || '',
          chapter_number: props.editData.chapter_number || '',
          chapter_order: props.editData.chapter_order ?? 1,
          chapter_description: props.editData.chapter_description || '',
        })
      } else {
        isEdit.value = false
        Object.assign(form, { chapter_name: '', chapter_number: '', chapter_order: 1, chapter_description: '' })
      }
    }
  }
)

watch(visible, (val) => emit('update:modelValue', val))

function handleClose() {
  formRef.value?.resetFields()
}

async function submit() {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return
  saving.value = true
  try {
    if (isEdit.value) {
      await setChapter(props.editData.chapter_id, { ...form })
      ElMessage.success('章节修改成功')
    } else {
      await addChapter({ ...form, course_information_id: props.courseId })
      ElMessage.success('章节新增成功')
    }
    visible.value = false
    emit('success')
  } finally {
    saving.value = false
  }
}
</script>
