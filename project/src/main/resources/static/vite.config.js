import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import { fileURLToPath, URL } from 'node:url'

export default defineConfig({
  // 你要的 base
  base: '/api/',

  plugins: [
    vue(),
    // 🔥 把出问题的 AutoImport 和 Components 全部注释掉！
  ],

  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./src', import.meta.url)),
    },
  },

  server: {
    port: 8080,
    host: 'localhost',
    strictPort: true,
    open: true,
    proxy: {
      '/api': {
        target: 'http://localhost:5003',
        changeOrigin: true,
      },
      '/user_group': {
        target: 'http://localhost:5003',
        changeOrigin: true,
      },
      '/user': {
        target: 'http://localhost:5003',
        changeOrigin: true,
      },
    },
  },
})