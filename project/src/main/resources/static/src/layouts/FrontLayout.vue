<template>
  <div class="front-layout">
    <!-- 顶部导航 -->
    <header class="front-header">
      <div class="header-inner">
        <!-- Logo -->
        <router-link to="/" class="logo">
          <span class="logo-icon">📚</span>
          <span class="logo-text">学智云</span>
        </router-link>

        <!-- 主导航 -->
        <nav class="main-nav">
          <router-link to="/" class="nav-item">首页</router-link>
          <router-link to="/courses" class="nav-item">课程</router-link>
        </nav>

        <!-- 右侧操作 -->
        <div class="header-right">
          <template v-if="userStore.isLoggedIn">
            <el-dropdown @command="handleCommand">
              <div class="user-avatar-wrap">
                <el-avatar :size="34" :src="userStore.avatar || undefined" :icon="UserFilled" @error="() => true" />
                <span class="username">{{ userStore.nickname }}</span>
                <el-icon><ArrowDown /></el-icon>
              </div>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item command="home">{{ workspaceEntryLabel }}</el-dropdown-item>
                  <el-dropdown-item command="profile">个人信息</el-dropdown-item>
                  <el-dropdown-item command="logout" divided>退出登录</el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </template>
          <template v-else>
            <router-link to="/login">
              <el-button type="primary" size="small">登录</el-button>
            </router-link>
            <router-link to="/register">
              <el-button size="small" plain>注册</el-button>
            </router-link>
          </template>
        </div>
      </div>
    </header>

    <!-- 主内容 -->
    <main class="front-main">
      <router-view />
    </main>

    <!-- 页脚 -->
    <footer class="front-footer">
      <p>© 2024 学智云 · 学生自主学习平台 &nbsp;|&nbsp; 助力每一位学习者</p>
    </footer>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { UserFilled, ArrowDown } from '@element-plus/icons-vue'
import { useRouter } from 'vue-router'
import { ElMessageBox } from 'element-plus'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()

/** 前台头部「工作台」入口文案：管理员 / 教师 / 学生 */
const workspaceEntryLabel = computed(() => {
  const r = userStore.role
  if (r === '管理员') return '管理中心'
  if (r === '教师' || r === '教师用户') return '我的教学后台'
  return '我的学习中心'
})

const roleHomeMap = {
  '学生': '/student/dashboard',
  '学生用户': '/student/dashboard',
  '教师': '/teacher/dashboard',
  '教师用户': '/teacher/dashboard',
  '管理员': '/admin/dashboard',
}

async function handleCommand(cmd) {
  if (cmd === 'logout') {
    try {
      await ElMessageBox.confirm('确定要退出登录吗？', '提示', { type: 'warning' })
      await userStore.logout()
      router.push('/login')
    } catch {
      // 用户取消退出，忽略
    }
  } else if (cmd === 'home') {
    const role = userStore.role
    const target = roleHomeMap[role]
    if (target) router.push(target)
  } else if (cmd === 'profile') {
    const role = userStore.role
    if (role === '学生' || role === '学生用户') router.push('/student/profile')
    else if (role === '教师' || role === '教师用户') router.push('/teacher/profile')
    else if (role === '管理员') router.push('/admin/dashboard')
  }
}
</script>

<style lang="scss" scoped>
.front-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  background: var(--bg-base);
}

.front-header {
  position: sticky;
  top: 0;
  z-index: 100;
  background: #fff;
  border-bottom: 1px solid var(--border-color);
  box-shadow: var(--shadow-sm);

  .header-inner {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 24px;
    height: 64px;
    display: flex;
    align-items: center;
    gap: 32px;
  }
}

.logo {
  display: flex;
  align-items: center;
  gap: 8px;
  text-decoration: none;
  .logo-icon { font-size: 24px; }
  .logo-text {
    font-size: 20px;
    font-weight: 700;
    color: var(--primary);
    letter-spacing: 1px;
  }
}

.main-nav {
  display: flex;
  gap: 4px;
  .nav-item {
    padding: 6px 16px;
    border-radius: var(--radius-sm);
    text-decoration: none;
    color: var(--text-secondary);
    font-size: 15px;
    font-weight: 500;
    transition: var(--transition);
    &:hover, &.router-link-active {
      color: var(--primary);
      background: rgba(59,91,219,0.08);
    }
  }
}

.header-right {
  margin-left: auto;
  display: flex;
  align-items: center;
  gap: 12px;
}

.user-avatar-wrap {
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
  padding: 4px 8px;
  border-radius: var(--radius-sm);
  transition: var(--transition);
  &:hover { background: var(--bg-base); }
  .username {
    font-size: 14px;
    color: var(--text-primary);
    font-weight: 500;
  }
}

.front-main {
  flex: 1;
}

.front-footer {
  background: #1a1a2e;
  color: rgba(255,255,255,0.5);
  text-align: center;
  padding: 20px;
  font-size: 13px;
}
</style>
