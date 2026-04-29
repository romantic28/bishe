<template>
  <div class="teacher-layout">
    <aside class="sidebar" :class="{ collapsed }">
      <div class="sidebar-logo">
        <span class="logo-icon">🎓</span>
        <span v-if="!collapsed" class="logo-text">学智云</span>
      </div>

      <el-menu
        :default-active="activeMenu"
        :collapse="collapsed"
        router
        background-color="#0f3460"
        text-color="rgba(255,255,255,0.75)"
        active-text-color="#fff"
        class="sidebar-menu"
      >
        <el-menu-item index="/teacher/dashboard">
          <el-icon><House /></el-icon>
          <template #title>工作台</template>
        </el-menu-item>
        <el-menu-item index="/teacher/courses">
          <el-icon><Reading /></el-icon>
          <template #title>我的课程</template>
        </el-menu-item>
        <el-menu-item index="/teacher/question-bank">
          <el-icon><Collection /></el-icon>
          <template #title>题库管理</template>
        </el-menu-item>
        <el-menu-item index="/teacher/exams">
          <el-icon><Tickets /></el-icon>
          <template #title>试卷管理</template>
        </el-menu-item>
        <el-menu-item index="/teacher/grading">
          <el-icon><DocumentChecked /></el-icon>
          <template #title>答卷批改</template>
        </el-menu-item>
        <el-menu-item index="/teacher/assignments">
          <el-icon><EditPen /></el-icon>
          <template #title>作业管理</template>
        </el-menu-item>
        <el-menu-item index="/teacher/resources">
          <el-icon><FolderOpened /></el-icon>
          <template #title>教学资源</template>
        </el-menu-item>
        <el-menu-item index="/teacher/analytics">
          <el-icon><TrendCharts /></el-icon>
          <template #title>教学分析</template>
        </el-menu-item>
        <el-menu-item index="/teacher/profile">
          <el-icon><User /></el-icon>
          <template #title>个人信息</template>
        </el-menu-item>
      </el-menu>
    </aside>

    <div class="main-wrapper">
      <header class="top-bar">
        <div class="top-bar-left">
          <el-button
            :icon="collapsed ? Expand : Fold"
            circle size="small"
            @click="collapsed = !collapsed"
          />
          <el-breadcrumb separator="/">
            <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
            <el-breadcrumb-item>{{ currentTitle }}</el-breadcrumb-item>
          </el-breadcrumb>
        </div>
        <div class="top-bar-right">
          <el-tag type="warning" size="small">教师</el-tag>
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
  House, Reading, Collection, Tickets, DocumentChecked, EditPen, TrendCharts,
  User, UserFilled, ArrowDown, Expand, Fold, FolderOpened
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
    router.push('/teacher/profile')
  }
}
</script>

<style lang="scss" scoped>
.teacher-layout {
  display: flex;
  height: 100vh;
  overflow: hidden;
  background: var(--bg-base);
}

.sidebar {
  width: 220px;
  min-height: 100vh;
  background: #0f3460;
  display: flex;
  flex-direction: column;
  flex-shrink: 0;
  transition: width 0.25s ease;
  overflow: hidden;

  &.collapsed { width: 64px; }

  .sidebar-logo {
    height: 64px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    padding: 0 16px;
    border-bottom: 1px solid rgba(255,255,255,0.08);
    .logo-icon { font-size: 22px; }
    .logo-text { font-size: 18px; font-weight: 700; color: #fff; white-space: nowrap; }
  }

  .sidebar-menu {
    border-right: none;
    flex: 1;
    :deep(.el-menu-item) {
      height: 48px;
      border-radius: 8px;
      margin: 2px 8px;
      width: calc(100% - 16px);
      &.is-active { background: #e94560 !important; }
      &:hover:not(.is-active) { background: rgba(255,255,255,0.08) !important; }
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
  .top-bar-left { display: flex; align-items: center; gap: 16px; }
  .top-bar-right { display: flex; align-items: center; gap: 12px; }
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
  .uname { font-size: 14px; font-weight: 500; color: var(--text-primary); }
}

.page-content {
  flex: 1;
  overflow-y: auto;
  padding: 24px;
}
</style>
