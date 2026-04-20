import request from '@/utils/request'

// 查询垃圾分类列表
export function listCategoryclassification(query) {
  return request({
    url: '/categoryClassification/categoryClassification/list',
    method: 'get',
    params: query
  })
}

// 查询垃圾分类详细
export function getCategoryclassification(recordId) {
  return request({
    url: '/categoryClassification/categoryClassification/' + recordId,
    method: 'get'
  })
}

// 新增垃圾分类
export function addCategoryclassification(data) {
  return request({
    url: '/categoryClassification/categoryClassification',
    method: 'post',
    data: data
  })
}

// 修改垃圾分类
export function updateCategoryclassification(data) {
  return request({
    url: '/categoryClassification/categoryClassification',
    method: 'put',
    data: data
  })
}

// 删除垃圾分类
export function delCategoryclassification(recordId) {
  return request({
    url: '/categoryClassification/categoryClassification/' + recordId,
    method: 'delete'
  })
}

// 预测垃圾图片
export function predictGarbageCategory(file) {
  const formData = new FormData()
  formData.append('file', file)
  return request({
    url: '/categoryClassification/categoryClassification/predict',
    method: 'post',
    data: formData,
    headers: {
      'Content-Type': 'multipart/form-data'
    }
  })
}

// 获取垃圾统计数据
export function getGarbageStats() {
  return request({
    url: '/categoryClassification/categoryClassification/stats',
    method: 'get'
  })
}
