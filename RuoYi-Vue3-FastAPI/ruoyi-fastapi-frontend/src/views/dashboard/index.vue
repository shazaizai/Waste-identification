<template>
  <div class="dashboard-container">
    <div class="welcome-section">
      <el-card shadow="hover">
        <template #header>
          <div class="card-header">
            <span>智能垃圾分类系统</span>
          </div>
        </template>
        <div class="welcome-content">
          <h2 class="welcome-title">欢迎使用智能垃圾分类系统</h2>
          <p class="welcome-desc">本系统使用ResNet分类网络进行垃圾自动分类，帮助您更高效地管理垃圾数据。</p>
        </div>
      </el-card>
    </div>
    
    <div class="stats-section">
      <el-row :gutter="20">
        <el-col :xs="24" :sm="12" :md="6">
          <el-card shadow="hover" class="stat-card primary-card">
            <div class="stat-content">
              <div class="stat-icon">
                <el-icon :size="28"><Delete /></el-icon>
              </div>
              <div class="stat-info">
                <h3 class="stat-value">{{ totalGarbageCount }}</h3>
                <p class="stat-label">总垃圾数量</p>
              </div>
            </div>
          </el-card>
        </el-col>
        
        <el-col :xs="24" :sm="12" :md="6">
          <el-card shadow="hover" class="stat-card secondary-card">
            <div class="stat-content">
              <div class="stat-icon">
                <el-icon :size="28"><Check /></el-icon>
              </div>
              <div class="stat-info">
                <h3 class="stat-value">{{ processedGarbageCount }}</h3>
                <p class="stat-label">已处理垃圾</p>
              </div>
            </div>
          </el-card>
        </el-col>
        
        <el-col :xs="24" :sm="12" :md="6">
          <el-card shadow="hover" class="stat-card warning-card">
            <div class="stat-content">
              <div class="stat-icon">
                <el-icon :size="28"><Timer /></el-icon>
              </div>
              <div class="stat-info">
                <h3 class="stat-value">{{ pendingGarbageCount }}</h3>
                <p class="stat-label">待处理垃圾</p>
              </div>
            </div>
          </el-card>
        </el-col>

      </el-row>
    </div>
    
    <div class="charts-section">
      <el-card shadow="hover">
        <template #header>
          <div class="card-header">
            <span>数据统计图表</span>
          </div>
        </template>
        <div class="charts-container">
          <el-row :gutter="20">
            <el-col :xs="24" :lg="12">
              <div class="chart-item">
                <h3 class="chart-title">各类垃圾数量占比</h3>
                <div class="chart-wrapper">
                  <div ref="garbagePieChart" class="chart"></div>
                </div>
              </div>
            </el-col>
            <el-col :xs="24" :lg="12">
              <div class="chart-item">
                <h3 class="chart-title">未处理垃圾占比</h3>
                <div class="chart-wrapper">
                  <div ref="pendingPieChart" class="chart"></div>
                </div>
              </div>
            </el-col>
            <el-col :xs="24">
              <div class="chart-item">
                <h3 class="chart-title">每日垃圾录入趋势</h3>
                <div class="chart-wrapper">
                  <div ref="dailyBarChart" class="chart chart-large"></div>
                </div>
              </div>
            </el-col>
          </el-row>
        </div>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import { parseTime } from '@/utils/ruoyi'
import { listCategoryclassification, getGarbageStats } from '@/api/categoryClassification/categoryClassification'
import { Delete, Check, Timer, User } from '@element-plus/icons-vue'
import * as echarts from 'echarts'

// 统计数据
const totalGarbageCount = ref(0)
const processedGarbageCount = ref(0)
const pendingGarbageCount = ref(0)
const totalUsersCount = ref(0)

// 图表引用
const garbagePieChart = ref(null)
const pendingPieChart = ref(null)
const dailyBarChart = ref(null)

// 图表实例
let garbagePieChartInstance = null
let pendingPieChartInstance = null
let dailyBarChartInstance = null

// 垃圾类别映射
const idToCategoryMap = {
  4: '砖石废料',
  1: '废金属',
  2: '废玻璃',
  3: '废塑料'
};

// 初始化数据
onMounted(async () => {
  await loadDashboardData()
  setTimeout(async () => {
    await initCharts()
  }, 100)
})

// 清理图表实例
onUnmounted(() => {
  if (garbagePieChartInstance) {
    garbagePieChartInstance.dispose()
  }
  if (pendingPieChartInstance) {
    pendingPieChartInstance.dispose()
  }
  if (dailyBarChartInstance) {
    dailyBarChartInstance.dispose()
  }
})

// 加载仪表盘数据
async function loadDashboardData() {
  try {
    // 调用后端统计API
    const response = await getGarbageStats()
    if (response.code === 200) {
      totalGarbageCount.value = response.data.totalGarbageCount
      processedGarbageCount.value = response.data.processedGarbageCount
      pendingGarbageCount.value = response.data.pendingGarbageCount
      // 暂时使用模拟数据
      totalUsersCount.value = 10
    }
  } catch (error) {
    console.error('加载数据失败:', error)
    // 使用默认数据
    totalGarbageCount.value = 156
    processedGarbageCount.value = 89
    pendingGarbageCount.value = 67
    totalUsersCount.value = 10
  } finally {
    // 重新初始化图表
    await initCharts()
  }
}

// 初始化图表
async function initCharts() {
  await initGarbagePieChart()
  await initPendingPieChart()
  await initDailyBarChart()
}

// 初始化各类垃圾数量占比图表
async function initGarbagePieChart() {
  if (!garbagePieChart.value) return
  
  if (garbagePieChartInstance) {
    garbagePieChartInstance.dispose()
  }
  
  garbagePieChartInstance = echarts.init(garbagePieChart.value)
  
  // 准备图表数据
  let chartData = []
  
  try {
    // 调用API获取分类数据
    const response = await listCategoryclassification({ pageNum: 1, pageSize: 100 })
    if (response.code === 200 && response.rows) {
      // 统计各类垃圾数量
      const categoryCount = {}
      response.rows.forEach(item => {
        const categoryId = item.categoryId
        if (categoryId !== undefined && categoryId !== null) {
          categoryCount[categoryId] = (categoryCount[categoryId] || 0) + 1
        }
      })
      
      // 转换为图表数据格式
      chartData = Object.entries(categoryCount).map(([id, count]) => ({
        name: idToCategoryMap[id] || '未知',
        value: count
      }))
    }
  } catch (error) {
    console.error('获取垃圾分类数据失败:', error)
    // 使用默认数据
    chartData = [
      { value: 45, name: '易拉罐' },
      { value: 25, name: '玻璃' },
      { value: 20, name: '塑料' },
      { value: 10, name: '砖石废料' }
    ]
  }
  
  const option = {
    tooltip: {
      trigger: 'item',
      formatter: '{a} <br/>{b}: {c} ({d}%)'
    },
    legend: {
      orient: 'vertical',
      left: 10,
      top: 'center'
    },
    series: [
      {
        name: '垃圾类别',
        type: 'pie',
        radius: '70%',
        center: ['60%', '50%'],
        data: chartData,
        emphasis: {
          itemStyle: {
            shadowBlur: 10,
            shadowOffsetX: 0,
            shadowColor: 'rgba(0, 0, 0, 0.5)'
          }
        }
      }
    ]
  }
  
  garbagePieChartInstance.setOption(option)
  
  // 监听窗口大小变化
  window.addEventListener('resize', () => {
    garbagePieChartInstance.resize()
  })
}

// 初始化未处理垃圾占比图表
async function initPendingPieChart() {
  if (!pendingPieChart.value) return
  
  if (pendingPieChartInstance) {
    pendingPieChartInstance.dispose()
  }
  
  pendingPieChartInstance = echarts.init(pendingPieChart.value)
  
  // 准备图表数据
  let processedCount = 0
  let pendingCount = 0
  
  try {
    // 调用API获取分类数据
    const response = await listCategoryclassification({ pageNum: 1, pageSize: 100 })
    if (response.code === 200 && response.rows) {
      // 统计已处理和未处理的垃圾数量
      response.rows.forEach(item => {
        if (item.status === '1') {
          processedCount++
        } else {
          pendingCount++
        }
      })
    }
  } catch (error) {
    console.error('获取垃圾处理状态数据失败:', error)
    // 使用默认数据
    processedCount = processedGarbageCount.value
    pendingCount = pendingGarbageCount.value
  }
  
  const option = {
    tooltip: {
      trigger: 'item',
      formatter: '{a} <br/>{b}: {c} ({d}%)'
    },
    legend: {
      orient: 'vertical',
      left: 10,
      top: 'center'
    },
    series: [
      {
        name: '处理状态',
        type: 'pie',
        radius: '70%',
        center: ['60%', '50%'],
        data: [
          { value: processedCount, name: '已处理' },
          { value: pendingCount, name: '待处理' }
        ],
        emphasis: {
          itemStyle: {
            shadowBlur: 10,
            shadowOffsetX: 0,
            shadowColor: 'rgba(0, 0, 0, 0.5)'
          }
        }
      }
    ]
  }
  
  pendingPieChartInstance.setOption(option)
  
  // 监听窗口大小变化
  window.addEventListener('resize', () => {
    pendingPieChartInstance.resize()
  })
}

// 初始化每日垃圾录入趋势图表
async function initDailyBarChart() {
  if (!dailyBarChart.value) return
  
  if (dailyBarChartInstance) {
    dailyBarChartInstance.dispose()
  }
  
  dailyBarChartInstance = echarts.init(dailyBarChart.value)
  
  // 生成最近7天的日期
  const dates = []
  const dateMap = new Map()
  
  // 初始化最近7天的日期和计数
  for (let i = 6; i >= 0; i--) {
    const date = new Date()
    date.setDate(date.getDate() - i)
    // 确保日期是本地时间，避免时区问题
    const dateStr = date.getMonth() + 1 + '/' + date.getDate()
    // 生成本地日期键（YYYY-MM-DD格式）
    const year = date.getFullYear()
    const month = String(date.getMonth() + 1).padStart(2, '0')
    const day = String(date.getDate()).padStart(2, '0')
    const dateKey = `${year}-${month}-${day}`
    dates.push(dateStr)
    dateMap.set(dateKey, 0)
    // console.log('初始化日期:', dateStr, '日期键:', dateKey)
  }
  
  // 准备图表数据
  let chartData = Array(7).fill(0)
  
  try {
    // 调用API获取分类数据
    const response = await listCategoryclassification({ pageNum: 1, pageSize: 100 })
    // console.log('API响应:', response)
    if (response.code === 200 && response.rows) {
      // console.log('数据行数:', response.rows.length)
      // 按日期统计垃圾数量
      response.rows.forEach(item => {
        if (item.uploadTime) {
          try {
            // console.log('原始uploadTime:', item.uploadTime)
            // 处理不同格式的日期
            let uploadDate
            if (typeof item.uploadTime === 'string') {
              // 如果是字符串，处理不同格式
              if (item.uploadTime.includes(' ')) {
                // 处理 "2026-03-04 03:22:50" 格式
                uploadDate = new Date(item.uploadTime.replace(' ', 'T'))
              } else {
                // 其他字符串格式
                uploadDate = new Date(item.uploadTime)
              }
            } else if (item.uploadTime instanceof Date) {
              // 如果是Date对象，直接使用
              uploadDate = item.uploadTime
            } else {
              // 其他情况，尝试转换
              uploadDate = new Date(item.uploadTime)
            }
            
            // console.log('解析后的日期:', uploadDate)
            // 生成本地日期键（YYYY-MM-DD格式）
            const year = uploadDate.getFullYear()
            const month = String(uploadDate.getMonth() + 1).padStart(2, '0')
            const day = String(uploadDate.getDate()).padStart(2, '0')
            const dateKey = `${year}-${month}-${day}`
            // console.log('日期键:', dateKey)
            
            // 检查是否在最近7天内
            // console.log('dateMap包含该日期键:', dateMap.has(dateKey))
            if (dateMap.has(dateKey)) {
              const currentCount = dateMap.get(dateKey)
              dateMap.set(dateKey, currentCount + 1)
              // console.log('更新后的计数:', dateMap.get(dateKey))
            }
          } catch (dateError) {
            // console.error('日期解析错误:', dateError)
          }
        }
      })
      
      // console.log('最终dateMap:', Array.from(dateMap.entries()))
      // 转换为图表数据格式
      chartData = dates.map(dateStr => {
        // 找到对应的dateKey
        const targetDate = new Date()
        const [month, day] = dateStr.split('/')
        targetDate.setMonth(parseInt(month) - 1)
        targetDate.setDate(parseInt(day))
        // 生成本地日期键（YYYY-MM-DD格式）
        const year = targetDate.getFullYear()
        const monthStr = String(targetDate.getMonth() + 1).padStart(2, '0')
        const dayStr = String(targetDate.getDate()).padStart(2, '0')
        const dateKey = `${year}-${monthStr}-${dayStr}`
        const count = dateMap.get(dateKey) || 0
        // console.log('处理日期:', dateStr, '日期键:', dateKey, '计数:', count)
        return count
      })
      // console.log('最终图表数据:', chartData)
    }
  } catch (error) {
    console.error('获取垃圾录入趋势数据失败:', error)
    // 使用默认数据
    chartData = [12, 19, 3, 5, 2, 3, 15]
  }
  
  const option = {
    tooltip: {
      trigger: 'axis',
      axisPointer: {
        type: 'shadow'
      }
    },
    legend: {
      data: ['垃圾数量']
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'category',
      data: dates
    },
    yAxis: {
      type: 'value'
    },
    series: [
      {
        name: '垃圾数量',
        type: 'bar',
        data: chartData,
        itemStyle: {
          color: '#409eff'
        }
      }
    ]
  }
  
  dailyBarChartInstance.setOption(option)
  
  // 监听窗口大小变化
  window.addEventListener('resize', () => {
    dailyBarChartInstance.resize()
  })
}
</script>

<style scoped lang="scss">
.dashboard-container {
  padding: 20px;
  background-color: #f5f7fa;
  min-height: calc(100vh - 64px);
}

.welcome-section {
  margin-bottom: 24px;
}

.welcome-content {
  padding: 20px 0;
}

.welcome-title {
  font-size: 24px;
  font-weight: bold;
  color: #303133;
  margin-bottom: 12px;
}

.welcome-desc {
  font-size: 16px;
  color: #606266;
}

.stats-section {
  margin-bottom: 24px;
}

.stat-card {
  height: 120px;
  border-radius: 8px;
  overflow: hidden;
  transition: all 0.3s ease;
  
  &:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
  }
}

.primary-card {
  border-left: 4px solid #409eff;
}

.secondary-card {
  border-left: 4px solid #67c23a;
}

.warning-card {
  border-left: 4px solid #e6a23c;
}

.info-card {
  border-left: 4px solid #909399;
}

.stat-content {
  display: flex;
  align-items: center;
  padding: 20px;
  height: 100%;
}

.stat-icon {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 20px;
}

.primary-card .stat-icon {
  background-color: rgba(64, 158, 255, 0.1);
  color: #409eff;
}

.secondary-card .stat-icon {
  background-color: rgba(103, 194, 58, 0.1);
  color: #67c23a;
}

.warning-card .stat-icon {
  background-color: rgba(230, 162, 60, 0.1);
  color: #e6a23c;
}

.info-card .stat-icon {
  background-color: rgba(144, 147, 153, 0.1);
  color: #909399;
}

.stat-info {
  flex: 1;
}

.stat-value {
  font-size: 24px;
  font-weight: bold;
  color: #303133;
  margin-bottom: 4px;
}

.stat-label {
  font-size: 14px;
  color: #606266;
}

.recent-garbage-section {
  margin-bottom: 24px;
}

.charts-section {
  margin-bottom: 24px;
}

.charts-container {
  padding: 10px 0;
}

.chart-item {
  margin-bottom: 20px;
}

.chart-title {
  font-size: 16px;
  font-weight: bold;
  color: #303133;
  margin-bottom: 16px;
}

.chart-wrapper {
  position: relative;
  width: 100%;
}

.chart {
  width: 100%;
  height: 300px;
}

.chart-large {
  height: 400px;
}

.card-header {
  display: flex;
  align-items: center;
  font-size: 16px;
  font-weight: bold;
  color: #303133;
}

.table-container {
  margin-top: 16px;
}

// 响应式设计
@media (max-width: 768px) {
  .dashboard-container {
    padding: 10px;
  }
  
  .welcome-title {
    font-size: 20px;
  }
  
  .stat-card {
    height: 100px;
  }
  
  .stat-content {
    padding: 15px;
  }
  
  .stat-icon {
    width: 40px;
    height: 40px;
    margin-right: 15px;
  }
  
  .stat-value {
    font-size: 20px;
  }
  
  .chart {
    height: 250px;
  }
  
  .chart-large {
    height: 300px;
  }
}
</style>
