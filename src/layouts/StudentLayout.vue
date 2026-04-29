<template>
  <div class="student-layout">
    <!-- 侧边栏 -->
    <aside class="sidebar" :class="{ collapsed }">
      <div class="sidebar-logo">
        <span class="logo-icon">📚</span>
        <span v-if="!collapsed" class="logo-text">学智云</span>
      </div>

      <el-menu
        :default-active="activeMenu"
        :collapse="collapsed"
        router
        background-color="#1a1a2e"
        text-color="rgba(255,255,255,0.7)"
        active-text-color="#fff"
        class="sidebar-menu"
      >
        <el-menu-item index="/student/dashboard">
          <el-icon><House /></el-icon>
          <template #title>学习中心</template>
        </el-menu-item>
        <el-menu-item index="/courses">
          <el-icon><Reading /></el-icon>
          <template #title>浏览课程</template>
        </el-menu-item>
        <el-menu-item index="/student/assignments">
          <el-icon><Document /></el-icon>
          <template #title>我的作业</template>
        </el-menu-item>
        <el-menu-item index="/student/exams">
          <el-icon><EditPen /></el-icon>
          <template #title>在线测试</template>
        </el-menu-item>
        <el-menu-item index="/student/wrong-book">
          <el-icon><Warning /></el-icon>
          <template #title>我的错题本</template>
        </el-menu-item>
        <el-menu-item index="/student/checkin">
          <el-icon><Calendar /></el-icon>
          <template #title>学习打卡</template>
        </el-menu-item>
        <el-menu-item index="/student/profile">
          <el-icon><User /></el-icon>
          <template #title>个人信息</template>
        </el-menu-item>
      </el-menu>
    </aside>

    <!-- 右侧主区域 -->
    <div class="main-wrapper">
      <!-- 顶部栏 -->
      <header class="top-bar">
        <div class="top-bar-left">
          <el-button
            :icon="collapsed ? Expand : Fold"
            circle size="small"
            @click="collapsed = !collapsed"
          />
          <el-breadcrumb separator="/" class="breadcrumb">
            <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
            <el-breadcrumb-item>{{ currentTitle }}</el-breadcrumb-item>
          </el-breadcrumb>
        </div>
        <div class="top-bar-right">
          <MessageEntry />
          <el-dropdown @command="handleCommand">
            <div class="user-info">
              <el-avatar :size="30" :src="userStore.avatar" :icon="UserFilled" />
              <span class="uname">{{ userStore.nickname }}</span>
              <el-icon><ArrowDown /></el-icon>
            </div>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="profile">个人信息</el-dropdown-item>
                <el-dropdown-item command="logout" divided>退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </header>

      <!-- 页面内容 -->
      <main class="page-content">
        <router-view />
      </main>
    </div>
  </div>
</template>

<script setup>
import { computed, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessageBox } from 'element-plus'
import {
  House, Reading, Document, EditPen, Calendar,
  User, UserFilled, ArrowDown, Expand, Fold, Warning
} from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'
import MessageEntry from '@/components/MessageEntry.vue'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const collapsed = ref(false)

const activeMenu = computed(() => route.path)
const currentTitle = computed(() => route.meta.title || '')

async function handleCommand(cmd) {
  if (cmd === 'logout') {
    await ElMessageBox.confirm('确定要退出登录吗？', '提示', { type: 'warning' })
    await userStore.logout()
    router.push('/login')
  } else if (cmd === 'profile') {
    router.push('/student/profile')
  }
}
</script>

<style lang="scss" scoped>
.student-layout {
  display: flex;
  height: 100vh;
  overflow: hidden;
  background: var(--bg-base);
}

.sidebar {
  width: 220px;
  min-height: 100vh;
  background: #1a1a2e;
  display: flex;
  flex-direction: column;
  flex-shrink: 0;
  transition: width 0.25s ease;
  overflow: hidden;

  &.collapsed {
    width: 64px;
  }

  .sidebar-logo {
    height: 64px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    padding: 0 16px;
    border-bottom: 1px solid rgba(255,255,255,0.08);

    .logo-icon { font-size: 22px; }
    .logo-text {
      font-size: 18px;
      font-weight: 700;
      color: #fff;
      white-space: nowrap;
    }
  }

  .sidebar-menu {
    border-right: none;
    flex: 1;

    :deep(.el-menu-item) {
      height: 48px;
      border-radius: 8px;
      margin: 2px 8px;
      width: calc(100% - 16px);

      &.is-active {
        background: var(--primary) !important;
      }
      &:hover:not(.is-active) {
        background: rgba(255,255,255,0.08) !important;
      }
    }
  }
}

.main-wrapper {
  flex: 1;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.top-bar {
  height: 64px;
  background: #fff;
  border-bottom: 1px solid var(--border-color);
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-shrink: 0;
  box-shadow: var(--shadow-sm);

  .top-bar-left {
    display: flex;
    align-items: center;
    gap: 16px;
  }

  .top-bar-right {
    display: flex;
    align-items: center;
    gap: 12px;
  }
}

.breadcrumb {
  :deep(.el-breadcrumb__item) {
    font-size: 14px;
  }
}

.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  padding: 4px 8px;
  border-radius: var(--radius-sm);
  transition: var(--transition);
  &:hover { background: var(--bg-base); }

  .uname {
    font-size: 14px;
    font-weight: 500;
    color: var(--text-primary);
  }
}

.page-content {
  flex: 1;
  overflow-y: auto;
  padding: 24px;
}
</style>
