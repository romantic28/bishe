<template>
  <div class="auth-page">
    <!-- 动态粒子背景 -->
    <canvas ref="particleCanvas" class="particle-canvas"></canvas>
    <div class="auth-bg"></div>

    <div class="auth-card">
      <div class="auth-header">
        <div class="auth-logo">📚</div>
        <h1 class="auth-title">创建账号</h1>
        <p class="auth-subtitle">加入学智云，开启学习之旅</p>
      </div>

      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-position="top"
        size="large"
      >
        <el-form-item label="身份" prop="user_group">
          <el-radio-group v-model="form.user_group" class="role-group">
            <el-radio-button value="学生">学生</el-radio-button>
            <el-radio-button value="教师">教师</el-radio-button>
          </el-radio-group>
        </el-form-item>

        <el-form-item label="用户名" prop="username">
          <el-input v-model="form.username" placeholder="设置登录用户名" :prefix-icon="User" clearable />
        </el-form-item>

        <el-form-item label="昵称" prop="nickname">
          <el-input v-model="form.nickname" placeholder="你的昵称（可选）" :prefix-icon="UserFilled" clearable />
        </el-form-item>

        <el-form-item label="手机号" prop="phone">
          <el-input v-model="form.phone" placeholder="手机号" :prefix-icon="Phone" clearable />
        </el-form-item>

        <el-form-item label="邮箱" prop="email">
          <el-input v-model="form.email" placeholder="邮箱（可选）" :prefix-icon="Message" clearable />
        </el-form-item>

        <el-form-item label="密码" prop="password">
          <el-input v-model="form.password" type="password" placeholder="设置密码（至少6位）" :prefix-icon="Lock" show-password />
        </el-form-item>

        <el-form-item label="确认密码" prop="confirmPassword">
          <el-input v-model="form.confirmPassword" type="password" placeholder="再次输入密码" :prefix-icon="Lock" show-password />
        </el-form-item>

        <el-form-item>
          <el-button type="primary" class="submit-btn" :loading="loading" @click="handleRegister">
            注 册
          </el-button>
        </el-form-item>
      </el-form>

      <div class="auth-footer">
        已有账号？<router-link to="/login">立即登录</router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, UserFilled, Lock, Phone, Message } from '@element-plus/icons-vue'
import { register, login } from '@/api/auth'
import { addStudentUser, addTeacherUser, getUserObj } from '@/api/user'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()
const formRef = ref(null)
const loading = ref(false)
const particleCanvas = ref(null)
let animationId = null
let particles = []

const form = reactive({
  user_group: '学生',
  username: '',
  nickname: '',
  phone: '',
  email: '',
  password: '',
  confirmPassword: '',
})

const registerUserGroupMap = {
  '学生': '学生用户',
  '教师': '教师用户',
}

const roleHomeMap = {
  '学生': '/student/dashboard',
  '教师': '/teacher/dashboard',
}

const validateConfirmPwd = (rule, value, callback) => {
  if (value !== form.password) callback(new Error('两次输入的密码不一致'))
  else callback()
}

const rules = {
  user_group: [{ required: true, message: '请选择身份', trigger: 'change' }],
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  phone: [{ required: true, message: '请输入手机号', trigger: 'blur' }],
  password: [{ required: true, min: 6, message: '密码至少6位', trigger: 'blur' }],
  confirmPassword: [{ validator: validateConfirmPwd, trigger: 'blur' }],
}

// ========== 粒子动画 ==========
class Particle {
  constructor(canvas) {
    this.canvas = canvas
    this.x = Math.random() * canvas.width
    this.y = Math.random() * canvas.height
    this.size = Math.random() * 2 + 1
    this.speedX = (Math.random() - 0.5) * 1.5
    this.speedY = (Math.random() - 0.5) * 1.5
    this.opacity = Math.random() * 0.5 + 0.3
  }

  update() {
    this.x += this.speedX
    this.y += this.speedY

    if (this.x < 0 || this.x > this.canvas.width) this.speedX *= -1
    if (this.y < 0 || this.y > this.canvas.height) this.speedY *= -1

    this.x = Math.max(0, Math.min(this.canvas.width, this.x))
    this.y = Math.max(0, Math.min(this.canvas.height, this.y))
  }

  draw(ctx) {
    ctx.fillStyle = `rgba(59, 91, 219, ${this.opacity})`
    ctx.beginPath()
    ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2)
    ctx.fill()
  }
}

function initParticles() {
  const canvas = particleCanvas.value
  if (!canvas) return

  particles = []
  const particleCount = Math.min(50, Math.floor(canvas.width / 20))
  for (let i = 0; i < particleCount; i++) {
    particles.push(new Particle(canvas))
  }
}

function drawParticles() {
  const canvas = particleCanvas.value
  if (!canvas) return

  const ctx = canvas.getContext('2d')
  ctx.clearRect(0, 0, canvas.width, canvas.height)

  particles.forEach(particle => {
    particle.update()
    particle.draw(ctx)
  })

  for (let i = 0; i < particles.length; i++) {
    for (let j = i + 1; j < particles.length; j++) {
      const dx = particles[i].x - particles[j].x
      const dy = particles[i].y - particles[j].y
      const distance = Math.sqrt(dx * dx + dy * dy)

      if (distance < 100) {
        ctx.strokeStyle = `rgba(59, 91, 219, ${0.2 * (1 - distance / 100)})`
        ctx.lineWidth = 1
        ctx.beginPath()
        ctx.moveTo(particles[i].x, particles[i].y)
        ctx.lineTo(particles[j].x, particles[j].y)
        ctx.stroke()
      }
    }
  }

  animationId = requestAnimationFrame(drawParticles)
}

function resizeCanvas() {
  const canvas = particleCanvas.value
  if (!canvas) return
  canvas.width = window.innerWidth
  canvas.height = window.innerHeight
  initParticles()
}

async function handleRegister() {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return

  loading.value = true
  try {
    await register({
      username: form.username,
      password: form.password,
      nickname: form.nickname,
      phone: form.phone,
      email: form.email,
      user_group: registerUserGroupMap[form.user_group] || form.user_group,
    })

    const registerUserRes = await getUserObj({ username: form.username })
    const registerUser = registerUserRes.result?.obj
    const currentUserId = registerUser?.user_id ?? registerUser?.userId

    if (!currentUserId) {
      throw new Error('注册成功但未查询到用户ID')
    }

    const loginRes = await login({ username: form.username, password: form.password }).catch(() => null)
    const userInfo = loginRes?.result?.obj

    if (userInfo) {
      userStore.setLoginInfo(userInfo)
    }

    if (form.user_group === '学生') {
      await addStudentUser({
        student_name: form.nickname || form.username,
        student_mobile_phone: form.phone,
        user_id: currentUserId,
        create_by: currentUserId,
      })
    } else if (form.user_group === '教师') {
      await addTeacherUser({
        teachers_name: form.nickname || form.username,
        teachers_mobile_phone: form.phone,
        examine_state: '未审核',
        user_id: currentUserId,
        create_by: currentUserId,
      })
    }

    ElMessage.success('注册成功！')
    if (userInfo) {
      router.push(roleHomeMap[form.user_group] || '/')
    } else {
      ElMessage.warning('账号已创建，自动登录失败，请手动登录')
      router.push('/login')
    }
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  resizeCanvas()
  drawParticles()
  window.addEventListener('resize', resizeCanvas)
})

onUnmounted(() => {
  if (animationId) cancelAnimationFrame(animationId)
  window.removeEventListener('resize', resizeCanvas)
})
</script>

<style lang="scss" scoped>
.auth-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
  overflow: hidden;
  background: linear-gradient(
    135deg,
    #0f1419 0%,
    #1a1f3a 15%,
    #0d2b5f 30%,
    #1a3a52 45%,
    #2d1b4e 60%,
    #1f2d5f 75%,
    #0f1419 100%
  );
  animation: gradientShift 15s ease infinite;
  background-size: 400% 400%;

  @keyframes gradientShift {
    0% {
      background-position: 0% 50%;
    }
    50% {
      background-position: 100% 50%;
    }
    100% {
      background-position: 0% 50%;
    }
  }
}

.particle-canvas {
  position: absolute;
  inset: 0;
  z-index: 0;
  pointer-events: none;
}

.auth-bg {
  position: absolute;
  inset: 0;
  z-index: 0;
  background-image:
    radial-gradient(circle at 15% 30%, rgba(59, 91, 219, 0.35) 0%, transparent 40%),
    radial-gradient(circle at 85% 70%, rgba(245, 159, 0, 0.25) 0%, transparent 45%),
    radial-gradient(circle at 50% 50%, rgba(76, 175, 80, 0.15) 0%, transparent 50%),
    radial-gradient(circle at 20% 80%, rgba(156, 39, 176, 0.2) 0%, transparent 40%),
    radial-gradient(circle at 80% 20%, rgba(33, 150, 243, 0.2) 0%, transparent 45%);
  pointer-events: none;
  animation: glowPulse 8s ease-in-out infinite;

  @keyframes glowPulse {
    0%, 100% {
      opacity: 0.8;
    }
    50% {
      opacity: 1;
    }
  }
}

.auth-card {
  position: relative;
  z-index: 10;
  width: 460px;
  background: rgba(255, 255, 255, 0.98);
  border-radius: 20px;
  padding: 40px;
  box-shadow: 
    0 20px 60px rgba(0, 0, 0, 0.3),
    0 0 40px rgba(59, 91, 219, 0.2);
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.3);
  max-height: 90vh;
  overflow-y: auto;
  animation: slideUp 0.6s ease-out;

  // 自定义滚动条样式
  &::-webkit-scrollbar {
    width: 8px;
  }

  &::-webkit-scrollbar-track {
    background: transparent;
  }

  &::-webkit-scrollbar-thumb {
    background: linear-gradient(180deg, #3b5bdb 0%, #2d4aa8 100%);
    border-radius: 4px;
    transition: all 0.3s;

    &:hover {
      background: linear-gradient(180deg, #2d4aa8 0%, #1f3a7a 100%);
      width: 10px;
    }
  }

  // Firefox 滚动条
  scrollbar-color: #3b5bdb transparent;
  scrollbar-width: thin;

  @keyframes slideUp {
    from {
      opacity: 0;
      transform: translateY(30px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }
}

.auth-header {
  text-align: center;
  margin-bottom: 28px;

  .auth-logo {
    font-size: 40px;
    margin-bottom: 6px;
    display: inline-block;
    animation: float 3s ease-in-out infinite;

    @keyframes float {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }
  }

  .auth-title {
    font-size: 24px;
    font-weight: 800;
    background: linear-gradient(135deg, #3b5bdb 0%, #f59f00 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
    margin-bottom: 4px;
  }

  .auth-subtitle {
    color: #999;
    font-size: 13px;
  }
}

.role-group {
  width: 100%;
  :deep(.el-radio-button__inner) { width: 100%; }
}

.submit-btn {
  width: 100%;
  height: 46px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 10px;
  letter-spacing: 4px;
  background: linear-gradient(135deg, #3b5bdb 0%, #2d4aa8 100%);
  border: none;
  transition: all 0.3s;

  &:hover {
    box-shadow: 0 8px 20px rgba(59, 91, 219, 0.4);
    transform: translateY(-2px);
  }

  &:active {
    transform: translateY(0);
  }
}

.auth-footer {
  text-align: center;
  margin-top: 16px;
  font-size: 14px;
  color: #999;

  a {
    color: #3b5bdb;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s;

    &:hover {
      text-decoration: underline;
      color: #f59f00;
    }
  }
}

@media (max-width: 480px) {
  .auth-card {
    width: 90%;
    padding: 30px 20px;
  }

  .auth-header .auth-title {
    font-size: 20px;
  }
}
</style>
