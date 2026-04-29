<template>
  <div class="not-found">
    <div class="nf-content">
      <div class="nf-code">404</div>
      <h2 class="nf-title">页面不存在</h2>
      <p class="nf-desc">你访问的页面已消失在茫茫学海中...</p>
      <el-button type="primary" size="large" @click="router.push('/')">返回首页</el-button>
    </div>
  </div>
</template>

<script setup>
import { useRouter } from 'vue-router'
const router = useRouter()
</script>

<style lang="scss" scoped>
.not-found {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--bg-base);
}
.nf-content {
  text-align: center;
  .nf-code {
    font-size: 120px;
    font-weight: 900;
    line-height: 1;
    background: linear-gradient(135deg, var(--primary), var(--accent));
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    margin-bottom: 16px;
  }
  .nf-title { font-size: 28px; font-weight: 700; color: var(--text-primary); margin-bottom: 12px; }
  .nf-desc { color: var(--text-muted); font-size: 15px; margin-bottom: 32px; }
}
</style>
