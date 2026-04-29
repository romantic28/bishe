<template>
  <div class="admin-layout">
    <aside class="sidebar" :class="{ collapsed }">
      <div class="sidebar-logo">
        <span class="logo-icon">⚙️</span>
        <span v-if="!collapsed" class="logo-text">学智云管理</span>
      </div>

      <el-menu
        :default-active="activeMenu"
        :collapse="collapsed"
        router
        background-color="#1e1e2e"
        text-color="rgba(255,255,255,0.7)"
        active-text-color="#fff"
        class="sidebar-menu"
      >
        <el-menu-item index="/admin/dashboard">
          <el-icon><Odometer /></el-icon>
          <template #title>控制台</template>
        </el-menu-item>
        <el-sub-menu index="users">
          <template #title>
            <el-icon><UserFilled /></el-icon>
            <span>用户管理</span>
          </template>
          <el-menu-item index="/admin/users/students">学生管理</el-menu-item>
          <el-menu-item index="/admin/users/teachers">教师审核</el-menu-item>
        </el-sub-menu>
        <el-menu-item index="/admin/courses">
          <el-icon><Reading /></el-icon>
          <template #title>课程审核</template>
        </el-menu-item>
        <el-menu-item index="/admin/subjects">
          <el-icon><CollectionTag /></el-icon>
          <template #title>科目管理</template>
        </el-menu-item>
        <el-menu-item index="/admin/analytics">
          <el-icon><DataAnalysis /></el-icon>
          <template #title>数据统计</template>
        </el-menu-item>
        <el-menu-item index="/admin/announcements">
          <el-icon><Bell /></el-icon>
          <template #title>公告管理</template>
        </el-menu-item>
        <el-menu-item index="/admin/slides">
          <el-icon><Picture /></el-icon>
          <template #title>轮播图管理</template>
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
            <el-breadcrumb-item>管理后台</el-breadcrumb-item>
            <el-breadcrumb-item>{{ currentTitle }}</el-breadcrumb-item>
          </el-breadcrumb>
        </div>
        <div class="top-bar-right">
          <el-tag type="danger" size="small">管理员</el-tag>
          <MessageEntry />
          <el-dropdown @command="handleCommand">
            <div class="user-info">
              <el-avatar :size="30" :src="userStore.avatar || undefined" :icon="UserFilled" @error="() => true" />
              <span class="uname">{{ userStore.nickname }}</span>
              <el-icon><ArrowDown /></el-icon>
            </div>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="logout">退出登录</el-dropdown-item>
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
  Odometer, UserFilled, Reading, CollectionTag, DataAnalysis,
  Bell, Picture, ArrowDown, Expand, Fold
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
  }
}
</script>

<style lang="scss" scoped>
.admin-layout {
  display: flex;
  height: 100vh;
  overflow: hidden;
  background: var(--bg-base);
}

.sidebar {
  width: 220px;
  min-height: 100vh;
  background: #1e1e2e;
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
    .logo-icon { font-size: 20px; }
    .logo-text { font-size: 16px; font-weight: 700; color: #fff; white-space: nowrap; }
  }

  .sidebar-menu {
    border-right: none;
    flex: 1;
    :deep(.el-menu-item),
    :deep(.el-sub-menu__title) {
      border-radius: 8px;
      margin: 2px 8px;
      width: calc(100% - 16px);
    }
    :deep(.el-menu-item.is-active) {
      background: var(--primary) !important;
    }
    :deep(.el-menu-item:hover:not(.is-active)),
    :deep(.el-sub-menu__title:hover) {
      background: rgba(255,255,255,0.08) !important;
    }
    :deep(.el-sub-menu .el-menu-item) {
      padding-left: 48px !important;
      margin: 0 8px;
      width: calc(100% - 16px);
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
