<template>
  <div class="auth-page">
    <!-- 动态粒子背景 -->
    <canvas ref="particleCanvas" class="particle-canvas"></canvas>
    <div class="auth-bg"></div>

    <div class="auth-card">
      <div class="auth-header">
        <div class="auth-logo">📚</div>
        <h1 class="auth-title">学智云</h1>
        <p class="auth-subtitle">登录你的学习账户</p>
      </div>

      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-position="top"
        size="large"
        @submit.prevent="handleLogin"
      >
        <el-form-item label="账号" prop="username">
          <el-input
            v-model="form.username"
            placeholder="用户名 / 手机号 / 邮箱"
            :prefix-icon="User"
            clearable
          />
        </el-form-item>

        <el-form-item label="密码" prop="password">
          <el-input
            v-model="form.password"
            type="password"
            placeholder="请输入密码"
            :prefix-icon="Lock"
            show-password
            @keyup.enter="handleLogin"
          />
        </el-form-item>

        <!-- 图形验证码 -->
        <el-form-item label="验证码" prop="captcha">
          <div class="captcha-row">
            <el-input
              v-model="form.captcha"
              placeholder="请输入验证码"
              :prefix-icon="CircleCheck"
              maxlength="4"
              clearable
            />
            <div class="captcha-box" @click="refreshCaptcha">
              <canvas ref="captchaCanvas" class="captcha-canvas"></canvas>
              <span class="refresh-tip">点击刷新</span>
            </div>
          </div>
        </el-form-item>

        <div class="form-extra">
          <router-link to="/forgot-password" class="forgot-link">忘记密码？</router-link>
        </div>

        <el-form-item>
          <el-button
            type="primary"
            class="submit-btn"
            :loading="loading"
            native-type="submit"
            @click="handleLogin"
          >
            登 录
          </el-button>
        </el-form-item>
      </el-form>

      <div class="auth-footer">
        还没有账号？
        <router-link to="/register">立即注册</router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, onUnmounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, Lock, CircleCheck } from '@element-plus/icons-vue'
import { login } from '@/api/auth'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const formRef = ref(null)
const loading = ref(false)
const particleCanvas = ref(null)
const captchaCanvas = ref(null)
let animationId = null
let particles = []

const form = reactive({
  username: '',
  password: '',
  captcha: '',
})

let captchaCode = ''

const rules = {
  username: [{ required: true, message: '请输入账号', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
  captcha: [{ required: true, message: '请输入验证码', trigger: 'blur' }],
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

    // 边界反弹
    if (this.x < 0 || this.x > this.canvas.width) this.speedX *= -1
    if (this.y < 0 || this.y > this.canvas.height) this.speedY *= -1

    // 保持在画布内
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

  // 绘制粒子间的连线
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

// ========== 图形验证码 ==========
function generateCaptcha() {
  const chars = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ'
  captchaCode = ''
  for (let i = 0; i < 4; i++) {
    captchaCode += chars.charAt(Math.floor(Math.random() * chars.length))
  }
  drawCaptcha()
}

function drawCaptcha() {
  const canvas = captchaCanvas.value
  if (!canvas) return

  const ctx = canvas.getContext('2d')
  const width = canvas.width
  const height = canvas.height

  // 背景
  ctx.fillStyle = '#f0f0f0'
  ctx.fillRect(0, 0, width, height)

  // 干扰线
  for (let i = 0; i < 3; i++) {
    ctx.strokeStyle = `rgba(0,0,0,${Math.random() * 0.3})`
    ctx.lineWidth = Math.random() * 2 + 1
    ctx.beginPath()
    ctx.moveTo(Math.random() * width, Math.random() * height)
    ctx.lineTo(Math.random() * width, Math.random() * height)
    ctx.stroke()
  }

  // 干扰点
  for (let i = 0; i < 20; i++) {
    ctx.fillStyle = `rgba(0,0,0,${Math.random() * 0.3})`
    ctx.beginPath()
    ctx.arc(Math.random() * width, Math.random() * height, Math.random() * 2, 0, Math.PI * 2)
    ctx.fill()
  }

  // 验证码文字
  ctx.font = 'bold 32px Arial'
  ctx.fillStyle = '#333'
  ctx.textBaseline = 'middle'
  const charWidth = width / 4
  for (let i = 0; i < captchaCode.length; i++) {
    const x = charWidth * (i + 0.5)
    const y = height / 2
    const angle = (Math.random() - 0.5) * 0.4
    ctx.save()
    ctx.translate(x, y)
    ctx.rotate(angle)
    ctx.fillText(captchaCode[i], 0, 0)
    ctx.restore()
  }

  // 边框
  ctx.strokeStyle = '#ddd'
  ctx.lineWidth = 1
  ctx.strokeRect(0, 0, width, height)
}

function refreshCaptcha() {
  form.captcha = ''
  generateCaptcha()
}

async function handleLogin() {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return

  // 验证验证码
  if (form.captcha.toUpperCase() !== captchaCode) {
    ElMessage.error('验证码错误')
    refreshCaptcha()
    return
  }

  loading.value = true
  try {
    const res = await login({
      username: form.username,
      password: form.password,
    })
    const userInfo = res.result?.obj
    if (!userInfo) throw new Error('登录失败')

    userStore.setLoginInfo(userInfo)
    ElMessage.success(`欢迎回来，${userInfo.nickname || userInfo.username}！`)

    const redirect = route.query.redirect
    if (redirect) {
      router.push(redirect)
    } else {
      const role = userInfo.user_group || userInfo.userGroup || ''
      const roleHomeMap = {
        '学生': '/student/dashboard', '学生用户': '/student/dashboard',
        '教师': '/teacher/dashboard', '教师用户': '/teacher/dashboard',
        '管理员': '/admin/dashboard',
      }
      router.push(roleHomeMap[role] || '/')
    }
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  // 初始化粒子背景
  resizeCanvas()
  drawParticles()
  window.addEventListener('resize', resizeCanvas)

  // 初始化验证码
  generateCaptcha()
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

// 动态粒子背景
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
  width: 420px;
  background: rgba(255, 255, 255, 0.98);
  border-radius: 20px;
  padding: 40px;
  box-shadow: 
    0 20px 60px rgba(0, 0, 0, 0.3),
    0 0 40px rgba(59, 91, 219, 0.2);
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.3);
  animation: slideUp 0.6s ease-out;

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
  margin-bottom: 32px;

  .auth-logo {
    font-size: 48px;
    margin-bottom: 8px;
    display: inline-block;
    animation: float 3s ease-in-out infinite;

    @keyframes float {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }
  }

  .auth-title {
    font-size: 28px;
    font-weight: 800;
    background: linear-gradient(135deg, #3b5bdb 0%, #f59f00 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
    margin-bottom: 6px;
    letter-spacing: 2px;
  }

  .auth-subtitle {
    color: #999;
    font-size: 14px;
  }
}

// 验证码样式
.captcha-row {
  display: flex;
  gap: 12px;
  align-items: center;

  :deep(.el-input) {
    flex: 1;
  }
}

.captcha-box {
  position: relative;
  width: 120px;
  height: 44px;
  border: 1px solid #ddd;
  border-radius: 6px;
  overflow: hidden;
  cursor: pointer;
  transition: all 0.3s;
  display: flex;
  align-items: center;
  justify-content: center;

  &:hover {
    border-color: #3b5bdb;
    box-shadow: 0 0 8px rgba(59, 91, 219, 0.2);

    .refresh-tip {
      opacity: 1;
    }
  }

  .captcha-canvas {
    width: 100%;
    height: 100%;
    display: block;
  }

  .refresh-tip {
    position: absolute;
    font-size: 12px;
    color: #3b5bdb;
    font-weight: 600;
    opacity: 0;
    transition: opacity 0.3s;
    pointer-events: none;
  }
}

.form-extra {
  display: flex;
  justify-content: flex-end;
  margin: -8px 0 12px;

  .forgot-link {
    font-size: 13px;
    color: #3b5bdb;
    text-decoration: none;
    transition: all 0.3s;

    &:hover {
      text-decoration: underline;
      color: #f59f00;
    }
  }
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
  margin-top: 20px;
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

// 响应式
@media (max-width: 480px) {
  .auth-card {
    width: 90%;
    padding: 30px 20px;
  }

  .auth-header .auth-title {
    font-size: 24px;
  }

  .captcha-box {
    width: 100px;
  }
}
</style>
