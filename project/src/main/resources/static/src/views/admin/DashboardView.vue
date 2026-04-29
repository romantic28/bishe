<template>
  <div class="dashboard">
    <div class="stats-row">
      <div class="stat-card" v-for="s in statCards" :key="s.label" :style="`--accent:${s.color}`">
        <el-icon :size="36" class="stat-icon"><component :is="s.icon" /></el-icon>
        <div>
          <span class="stat-val">{{ s.val }}</span>
          <span class="stat-label">{{ s.label }}</span>
        </div>
      </div>
    </div>

    <div class="charts-row">
      <el-card shadow="never">
        <template #header>课程分类分布</template>
        <div ref="pieEl" class="chart-box"></div>
      </el-card>
      <el-card shadow="never">
        <template #header>近7日学习时长（分钟）</template>
        <div ref="barEl" class="chart-box"></div>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, nextTick } from 'vue'
import * as echarts from 'echarts'
import { UserFilled, Reading, Document, TrendCharts } from '@element-plus/icons-vue'
import { getUserList } from '@/api/user'
import { getCourseList } from '@/api/course'
import { getLearningBehaviorList } from '@/api/learn'
import { getStudentHomeworkList } from '@/api/exam'
import dayjs from 'dayjs'

const pieEl = ref(null)
const barEl = ref(null)
const studentCount = ref(0)
const courseCount = ref(0)
const behaviorCount = ref(0)
const homeworkCount = ref(0)

// 定义一组高对比度的颜色，避免重复
const chartColors = [
  '#3b5bdb', '#2f9e44', '#f59f00', '#e03131', '#1971c2', '#51cf66', '#ff922b', '#c92a2a',
  '#7048e8', '#f06595', '#22b8cf', '#f55f5f', '#868e96', '#1f77b4'
];

const statCards = computed(() => [
  { label: '注册学生', val: studentCount.value, icon: UserFilled, color: '#3b5bdb' },
  { label: '课程总数', val: courseCount.value, icon: Reading, color: '#2f9e44' },
  { label: '学习记录', val: behaviorCount.value, icon: TrendCharts, color: '#f59f00' },
  { label: '作业提交', val: homeworkCount.value, icon: Document, color: '#e03131' },
])

onMounted(async () => {
  // 并发请求所有数据
  const [uRes, cRes, bRes, hRes] = await Promise.allSettled([
    getUserList({ user_group: '学生', page: 1, limit: 1 }),
    getCourseList({ page: 1, limit: 200 }),
    getLearningBehaviorList({ page: 1, limit: 500 }), // 扩大范围确保数据拉全
    getStudentHomeworkList({ page: 1, limit: 1 }),
  ]);

  // 更新统计卡片数值
  studentCount.value = uRes.status === 'fulfilled' ? uRes.value.result?.count || 0 : 0;
  courseCount.value = cRes.status === 'fulfilled' ? cRes.value.result?.count || 0 : 0;
  behaviorCount.value = bRes.status === 'fulfilled' ? bRes.value.result?.count || 0 : 0;
  homeworkCount.value = hRes.status === 'fulfilled' ? hRes.value.result?.count || 0 : 0;

  // 等待 DOM 更新后渲染图表
  await nextTick();
  renderCharts();
})

async function renderCharts() {
  // --------------- 1. 优化课程分类环形图 ---------------
  const cRes = await getCourseList({ page: 1, limit: 200 });
  const courses = cRes.result?.list || [];
  
  // 统计分类数量
  const catMap = {};
  courses.forEach(c => {
    catMap[c.course_category] = (catMap[c.course_category] || 0) + 1;
  });
  
  const pieChart = echarts.init(pieEl.value);
  pieChart.setOption({
    tooltip: {
      trigger: 'item',
      formatter: '{b}: {c} 门 ({d}%)' // 优化提示框：显示名称、数量、占比
    },
    legend: {
      orient: 'horizontal',
      bottom: 0,
      left: 'center',
      textStyle: { fontSize: 11 },
      formatter: (name) => {
        const count = catMap[name] || 0;
        return `${name} (${count})`; // 图例直接显示数量
      }
    },
    series: [{
      name: '课程分类',
      type: 'pie',
      radius: ['40%', '65%'],
      data: Object.entries(catMap).map(([name, value], index) => ({
        name,
        value,
        itemStyle: {
          color: chartColors[index % chartColors.length], // 循环取色，避免重复
          borderRadius: 5 // 圆角设计，更美观
        }
      })),
      label: {
        show: true,
        formatter: '{b|{b}} : {c|{c}}', // 显示标签
        rich: {
          b: { fontSize: 10, color: '#333' },
          c: { fontSize: 10, color: '#666', fontWeight: 'bold' }
        }
      }
    }]
  });

  // --------------- 2. 优化近7日学习时长柱状图 ---------------
  const days = Array.from({ length: 7 }, (_, i) => dayjs().subtract(6 - i, 'day').format('YYYY-MM-DD'));
  const bRes2 = await getLearningBehaviorList({ page: 1, limit: 500 });
  const bList = bRes2.result?.list || [];
  
  // 初始化每日时长为 0
  const dayMap = {};
  days.forEach(d => dayMap[d] = 0);
  
  // 累加每日学习时长
  bList.forEach(b => {
    if (dayMap[b.study_date] !== undefined) {
      dayMap[b.study_date] += Number(b.learning_duration) || 0;
    }
  });

  const barChart = echarts.init(barEl.value);
  barChart.setOption({
    tooltip: {
      trigger: 'axis',
      formatter: '{b}: {c} 分钟'
    },
    grid: { left: '3%', right: '4%', bottom: '3%', containLabel: true }, // 自适应布局
    xAxis: {
      type: 'category',
      data: days.map(d => d.slice(5)), // 显示 MM-DD
      axisLabel: { interval: 0 } // 强制显示所有标签
    },
    yAxis: {
      type: 'value',
      name: '分钟',
      min: 0,
      // 动态设置最大值，优化显示：如果总时长为0，设置为10，否则设置为最大值+10%
      max: (value) => {
        const maxVal = value.max;
        return maxVal === 0 ? 10 : maxVal * 1.1;
      }
    },
    series: [{
      name: '学习时长',
      type: 'bar',
      data: days.map(d => Math.round(dayMap[d])),
      itemStyle: {
        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: '#3b5bdb' },
          { offset: 1, color: '#1971c2' }
        ]),
        borderRadius: [4, 4, 0, 0]
      },
      // 柱子上显示数值
      label: {
        show: true,
        position: 'top',
        formatter: '{c}'
      }
    }]
  });

  // 自适应窗口大小
  window.addEventListener('resize', () => {
    pieChart.resize();
    barChart.resize();
  });
}
</script>

<style lang="scss" scoped>
.dashboard { padding: 0; }
.stats-row {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  margin-bottom: 24px;
  @media (max-width: 768px) {
    grid-template-columns: repeat(2, 1fr);
  }
}
.stat-card {
  background: #fff;
  border-radius: var(--radius-md, 8px);
  padding: 20px;
  display: flex;
  align-items: center;
  gap: 16px;
  border: 1px solid var(--border-color, #e5e7eb);
  transition: transform 0.2s, box-shadow 0.2s;
  &:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0,0,0,0.05);
  }
  .stat-icon { color: var(--accent); flex-shrink: 0; }
  .stat-val {
    display: block;
    font-size: 28px;
    font-weight: 800;
    color: var(--text-primary, #1f2937);
  }
  .stat-label {
    font-size: 13px;
    color: var(--text-muted, #6b7280);
  }
}
.charts-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
  @media (max-width: 768px) {
    grid-template-columns: 1fr;
  }
}
.chart-box {
  height: 350px;
  width: 100%;
}
</style>