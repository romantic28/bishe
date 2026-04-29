<template>
  <div class="page-container">
    <div class="page-header"><h2>个人信息</h2></div>
    <div class="profile-layout">
      <!-- 头像区 -->
      <div class="avatar-section">
        <el-upload
          :show-file-list="false"
          :before-upload="uploadAvatar"
          accept="image/*"
          class="avatar-uploader"
        >
          <el-avatar :size="96" :src="form.avatar" :icon="UserFilled" class="avatar-img" />
          <div class="avatar-tip">点击更换头像</div>
        </el-upload>
      </div>

      <!-- 基本信息 -->
      <el-form ref="formRef" :model="form" :rules="rules" label-width="90px" style="max-width:500px">
        <el-form-item label="用户名">
          <el-input v-model="form.username" disabled />
        </el-form-item>
        <el-form-item label="昵称" prop="nickname">
          <el-input v-model="form.nickname" clearable />
        </el-form-item>
        <el-form-item label="手机号" prop="phone">
          <el-input v-model="form.phone" clearable />
        </el-form-item>
        <el-form-item label="邮箱" prop="email">
          <el-input v-model="form.email" clearable />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :loading="saving" @click="saveProfile">保存修改</el-button>
        </el-form-item>
      </el-form>

      <!-- 修改密码 -->
      <el-divider>修改密码</el-divider>
      <el-form ref="pwdRef" :model="pwdForm" :rules="pwdRules" label-width="90px" style="max-width:500px">
        <el-form-item label="旧密码" prop="o_password">
          <el-input v-model="pwdForm.o_password" type="password" show-password />
        </el-form-item>
        <el-form-item label="新密码" prop="password">
          <el-input v-model="pwdForm.password" type="password" show-password />
        </el-form-item>
        <el-form-item>
          <el-button type="warning" :loading="pwdSaving" @click="changePassword">修改密码</el-button>
        </el-form-item>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { ElMessage } from 'element-plus'
import { UserFilled } from '@element-plus/icons-vue'
import { setUser } from '@/api/user'
import { changePassword as changePwd } from '@/api/auth'
import { uploadFile } from '@/api/upload'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const formRef = ref(null)
const pwdRef = ref(null)
const saving = ref(false)
const pwdSaving = ref(false)

const form = reactive({
  username: userStore.userInfo?.username || '',
  nickname: userStore.userInfo?.nickname || '',
  phone: userStore.userInfo?.phone || '',
  email: userStore.userInfo?.email || '',
  avatar: userStore.userInfo?.avatar || '',
})

const pwdForm = reactive({ o_password: '', password: '' })

const rules = {
  nickname: [{ max: 20, message: '昵称不超过20个字符', trigger: 'blur' }],
}
const pwdRules = {
  o_password: [{ required: true, message: '请输入旧密码', trigger: 'blur' }],
  password: [{ required: true, min: 6, message: '新密码至少6位', trigger: 'blur' }],
}

async function uploadAvatar(file) {
  try {
    const res = await uploadFile(file)
    form.avatar = res.result?.url || ''
    ElMessage.success('头像上传成功')
  } catch {
    ElMessage.error('头像上传失败')
  }
  return false
}

async function saveProfile() {
  saving.value = true
  try {
    await setUser({ user_id: userStore.userId }, {
      nickname: form.nickname,
      phone: form.phone,
      email: form.email,
      avatar: form.avatar,
    })
    userStore.patchUserInfo({
      nickname: form.nickname,
      phone: form.phone,
      email: form.email,
      avatar: form.avatar,
    })
    ElMessage.success('保存成功')
  } finally {
    saving.value = false
  }
}

async function changePassword() {
  const valid = await pwdRef.value?.validate().catch(() => false)
  if (!valid) return
  pwdSaving.value = true
  try {
    await changePwd(pwdForm)
    ElMessage.success('密码修改成功，请重新登录')
    await userStore.logout()
  } finally {
    pwdSaving.value = false
  }
}
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 24px; h2 { font-size: 22px; font-weight: 700; } }
.profile-layout { background: #fff; border-radius: var(--radius-lg); padding: 32px; }
.avatar-section {
  margin-bottom: 28px;
  .avatar-uploader { display: inline-block; cursor: pointer; }
  .avatar-img { display: block; }
  .avatar-tip { font-size: 12px; color: var(--text-muted); text-align: center; margin-top: 6px; }
}
</style>
