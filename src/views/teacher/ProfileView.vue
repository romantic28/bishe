<template>
  <div class="profile-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <p class="eyebrow">Teacher Profile Center</p>
        <h1>个人信息</h1>
        <p class="hero-desc">维护教师资料、头像与联系方式，并在同一页面完成账号密码更新。</p>
      </div>
      <div class="hero-stats">
        <div class="stat-card">
          <span class="stat-label">用户名</span>
          <strong>{{ form.username || '--' }}</strong>
        </div>
        <div class="stat-card accent-indigo">
          <span class="stat-label">教师姓名</span>
          <strong>{{ form.teachers_name || '--' }}</strong>
        </div>
        <div class="stat-card accent-amber">
          <span class="stat-label">联系方式</span>
          <strong>{{ form.phone || form.email || '--' }}</strong>
        </div>
      </div>
    </div>

    <div class="profile-grid" v-loading="infoLoading">
      <div class="profile-card identity-card">
        <div class="card-head">
          <h3>头像与身份</h3>
          <p>建议上传清晰头像，方便在课程与资源页面识别身份。</p>
        </div>

        <el-upload :show-file-list="false" :before-upload="uploadAvatar" accept="image/*" class="avatar-uploader">
          <div class="avatar-shell">
            <el-avatar :size="104" :src="form.avatar" :icon="UserFilled" />
          </div>
          <div class="avatar-tip">点击更换头像</div>
        </el-upload>

        <div class="identity-meta">
          <div class="meta-item">
            <span>昵称</span>
            <strong>{{ form.nickname || '--' }}</strong>
          </div>
          <div class="meta-item">
            <span>邮箱</span>
            <strong>{{ form.email || '--' }}</strong>
          </div>
        </div>
      </div>

      <div class="profile-card form-card">
        <div class="card-head">
          <h3>基本资料</h3>
          <p>更新教师姓名、昵称、手机号与邮箱信息。</p>
        </div>

        <el-form ref="formRef" :model="form" label-width="90px" class="profile-form">
          <el-form-item label="用户名">
            <el-input v-model="form.username" disabled />
          </el-form-item>
          <el-form-item label="教师姓名">
            <el-input v-model="form.teachers_name" clearable placeholder="请输入真实姓名" />
          </el-form-item>
          <el-form-item label="昵称">
            <el-input v-model="form.nickname" clearable />
          </el-form-item>
          <el-form-item label="手机号">
            <el-input v-model="form.phone" clearable />
          </el-form-item>
          <el-form-item label="邮箱">
            <el-input v-model="form.email" clearable />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" :loading="saving" @click="save">保存修改</el-button>
          </el-form-item>
        </el-form>
      </div>
    </div>

    <div class="profile-card password-card">
      <div class="card-head">
        <h3>修改密码</h3>
        <p>修改完成后将退出当前登录状态，请使用新密码重新登录。</p>
      </div>

      <el-form :model="pwdForm" label-width="90px" class="password-form">
        <el-form-item label="旧密码">
          <el-input v-model="pwdForm.o_password" type="password" show-password />
        </el-form-item>
        <el-form-item label="新密码">
          <el-input v-model="pwdForm.password" type="password" show-password />
        </el-form-item>
        <el-form-item>
          <el-button type="warning" :loading="pwdSaving" @click="changePwd">修改密码</el-button>
        </el-form-item>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { UserFilled } from '@element-plus/icons-vue'
import { setUser, getTeacherUserById, setTeacherUser } from '@/api/user'
import { changePassword } from '@/api/auth'
import { uploadFile } from '@/api/upload'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const saving = ref(false)
const pwdSaving = ref(false)
const infoLoading = ref(false)
const teacherUserId = ref(null)

const form = reactive({
  username: userStore.userInfo?.username || '',
  nickname: userStore.userInfo?.nickname || '',
  teachers_name: '',
  phone: userStore.userInfo?.phone || '',
  email: userStore.userInfo?.email || '',
  avatar: userStore.userInfo?.avatar || '',
})
const pwdForm = reactive({ o_password: '', password: '' })

onMounted(async () => {
  infoLoading.value = true
  try {
    const res = await getTeacherUserById(userStore.userId)
    const t = res?.teacher_user
    if (t) {
      teacherUserId.value = t.teacher_user_id
      form.teachers_name = t.teachers_name || ''
      if (!form.nickname) form.nickname = t.teachers_name || ''
    }
  } catch {
  } finally {
    infoLoading.value = false
  }
})

async function uploadAvatar(file) {
  const res = await uploadFile(file)
  form.avatar = res.result?.url || ''
  return false
}

async function save() {
  saving.value = true
  try {
    await setUser(
      { user_id: userStore.userId },
      { nickname: form.nickname, phone: form.phone, email: form.email, avatar: form.avatar }
    )
    if (teacherUserId.value) {
      await setTeacherUser(teacherUserId.value, { teachers_name: form.teachers_name })
    }
    userStore.patchUserInfo({
      nickname: form.nickname,
      phone: form.phone,
      email: form.email,
      avatar: form.avatar,
    })
    ElMessage.success('保存成功')
  } finally { saving.value = false }
}

async function changePwd() {
  if (!pwdForm.o_password || !pwdForm.password) {
    ElMessage.warning('请填写完整')
    return
  }
  pwdSaving.value = true
  try {
    await changePassword(pwdForm)
    ElMessage.success('密码修改成功，请重新登录')
    await userStore.logout()
  } finally { pwdSaving.value = false }
}
</script>

<style lang="scss" scoped>
.profile-page {
  padding: 0;
}

.hero-panel {
  display: flex;
  justify-content: space-between;
  gap: 20px;
  padding: 26px 28px;
  margin-bottom: 18px;
  border-radius: 22px;
  color: #fff;
  background:
    radial-gradient(circle at top left, rgba(249, 115, 22, 0.16), transparent 30%),
    linear-gradient(135deg, #111827 0%, #7c2d12 56%, #ea580c 100%);
  box-shadow: 0 22px 48px rgba(234, 88, 12, 0.16);
}

.hero-copy {
  max-width: 620px;
}

.eyebrow {
  margin: 0 0 8px;
  font-size: 12px;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  color: rgba(255, 255, 255, 0.68);
}

.hero-copy h1 {
  margin: 0;
  font-size: 34px;
  font-weight: 800;
}

.hero-desc {
  margin: 12px 0 0;
  font-size: 14px;
  line-height: 1.8;
  color: rgba(255, 255, 255, 0.84);
}

.hero-stats {
  display: flex;
  gap: 14px;
  align-items: stretch;
}

.stat-card {
  min-width: 116px;
  max-width: 220px;
  padding: 16px 18px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.12);
  backdrop-filter: blur(10px);
}

.stat-label {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  color: rgba(255, 255, 255, 0.72);
}

.stat-card strong {
  font-size: 20px;
  line-height: 1.4;
  word-break: break-word;
}

.accent-indigo {
  background: rgba(99, 102, 241, 0.22);
}

.accent-amber {
  background: rgba(245, 158, 11, 0.22);
}

.profile-grid {
  display: grid;
  grid-template-columns: 320px minmax(0, 1fr);
  gap: 18px;
  margin-bottom: 18px;
}

.profile-card {
  padding: 22px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15, 23, 42, 0.06);
}

.card-head {
  margin-bottom: 18px;
}

.card-head h3 {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: #111827;
}

.card-head p {
  margin: 8px 0 0;
  font-size: 13px;
  color: #6b7280;
}

.identity-card {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.avatar-uploader {
  display: inline-flex;
  flex-direction: column;
  align-items: center;
  cursor: pointer;
}

.avatar-shell {
  padding: 10px;
  border-radius: 28px;
  background: linear-gradient(135deg, #fff7ed 0%, #ffedd5 100%);
}

.avatar-tip {
  font-size: 12px;
  color: #6b7280;
  text-align: center;
  margin-top: 10px;
}

.identity-meta {
  width: 100%;
  margin-top: 22px;
  display: grid;
  gap: 12px;
}

.meta-item {
  padding: 14px 16px;
  border-radius: 16px;
  background: #fff7ed;
}

.meta-item span {
  display: block;
  margin-bottom: 6px;
  font-size: 12px;
  color: #9a3412;
}

.meta-item strong {
  color: #7c2d12;
  word-break: break-word;
}

.profile-form,
.password-form {
  max-width: 520px;
}

.password-card {
  margin-bottom: 8px;
}

@media (max-width: 1024px) {
  .hero-panel,
  .profile-grid {
    grid-template-columns: 1fr;
    display: grid;
  }

  .hero-stats {
    flex-wrap: wrap;
  }
}

@media (max-width: 768px) {
  .profile-grid {
    grid-template-columns: 1fr;
  }
}
</style>
