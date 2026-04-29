<template>
  <div class="auth-page">
    <div class="auth-bg"></div>
    <div class="auth-card">
      <div class="auth-header">
        <div class="auth-logo">🔑</div>
        <h1 class="auth-title">找回密码</h1>
        <p class="auth-subtitle">通过验证码重置你的密码</p>
      </div>

      <el-form ref="formRef" :model="form" :rules="rules" label-position="top" size="large">
        <el-form-item label="用户名" prop="username">
          <el-input v-model="form.username" placeholder="请输入用户名" :prefix-icon="User" clearable />
        </el-form-item>

        <el-form-item label="验证码" prop="code">
          <el-input v-model="form.code" placeholder="请输入验证码" :prefix-icon="Key">
            <template #append>
              <el-button :disabled="codeDisabled" @click="sendCode">{{ codeText }}</el-button>
            </template>
          </el-input>
        </el-form-item>

        <el-form-item label="新密码" prop="password">
          <el-input v-model="form.password" type="password" placeholder="设置新密码（至少6位）" :prefix-icon="Lock" show-password />
        </el-form-item>

        <el-form-item label="确认新密码" prop="confirmPassword">
          <el-input v-model="form.confirmPassword" type="password" placeholder="再次输入新密码" :prefix-icon="Lock" show-password />
        </el-form-item>

        <el-form-item>
          <el-button type="primary" class="submit-btn" :loading="loading" @click="handleReset">
            重置密码
          </el-button>
        </el-form-item>
      </el-form>

      <div class="auth-footer">
        <router-link to="/login">← 返回登录</router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, Lock, Key } from '@element-plus/icons-vue'
import { forgetPassword } from '@/api/auth'

const router = useRouter()
const formRef = ref(null)
const loading = ref(false)
const codeDisabled = ref(false)
const codeText = ref('发送验证码')
let countdown = 60

const form = reactive({ username: '', code: '', password: '', confirmPassword: '' })

const validateConfirmPwd = (rule, value, callback) => {
  if (value !== form.password) callback(new Error('两次密码不一致'))
  else callback()
}

const rules = {
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  code: [{ required: true, message: '请输入验证码', trigger: 'blur' }],
  password: [{ required: true, min: 6, message: '密码至少6位', trigger: 'blur' }],
  confirmPassword: [{ validator: validateConfirmPwd, trigger: 'blur' }],
}

function sendCode() {
  if (!form.username) { ElMessage.warning('请先输入用户名'); return }
  codeDisabled.value = true
  codeText.value = `${countdown}s后重发`
  const timer = setInterval(() => {
    countdown--
    codeText.value = `${countdown}s后重发`
    if (countdown <= 0) {
      clearInterval(timer)
      codeDisabled.value = false
      codeText.value = '重新发送'
      countdown = 60
    }
  }, 1000)
  ElMessage.info('验证码已发送（请查看邮箱或联系管理员）')
}

async function handleReset() {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return
  loading.value = true
  try {
    await forgetPassword({ username: form.username, code: form.code, password: form.password })
    ElMessage.success('密码重置成功，请重新登录')
    router.push('/login')
  } finally {
    loading.value = false
  }
}
</script>

<style lang="scss" scoped>
.auth-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
  background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
}
.auth-bg {
  position: absolute;
  inset: 0;
  background-image: radial-gradient(circle at 20% 50%, rgba(59,91,219,0.15) 0%, transparent 50%),
    radial-gradient(circle at 80% 20%, rgba(245,159,0,0.1) 0%, transparent 40%);
  pointer-events: none;
}
.auth-card {
  position: relative;
  z-index: 1;
  width: 420px;
  background: rgba(255,255,255,0.97);
  border-radius: 20px;
  padding: 40px;
  box-shadow: 0 20px 60px rgba(0,0,0,0.3);
}
.auth-header {
  text-align: center;
  margin-bottom: 28px;
  .auth-logo { font-size: 40px; margin-bottom: 6px; }
  .auth-title { font-size: 24px; font-weight: 800; color: var(--primary); margin-bottom: 4px; }
  .auth-subtitle { color: var(--text-muted); font-size: 13px; }
}
.submit-btn {
  width: 100%;
  height: 46px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 10px;
  letter-spacing: 2px;
}
.auth-footer {
  text-align: center;
  margin-top: 20px;
  font-size: 14px;
  a { color: var(--primary); font-weight: 600; text-decoration: none; &:hover { text-decoration: underline; } }
}
</style>
