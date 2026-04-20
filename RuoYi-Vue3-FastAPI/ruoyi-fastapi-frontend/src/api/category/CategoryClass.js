import request from '@/utils/request'

// 查询垃圾类别列表
export function listCategoryclass(query) {
  return request({
    url: '/category/CategoryClass/list',
    method: 'get',
    params: query
  })
}

// 查询垃圾类别详细
export function getCategoryclass(categoryId) {
  return request({
    url: '/category/CategoryClass/' + categoryId,
    method: 'get'
  })
}

// 新增垃圾类别
export function addCategoryclass(data) {
  return request({
    url: '/category/CategoryClass',
    method: 'post',
    data: data
  })
}

// 修改垃圾类别
export function updateCategoryclass(data) {
  return request({
    url: '/category/CategoryClass',
    method: 'put',
    data: data
  })
}

// 删除垃圾类别
export function delCategoryclass(categoryId) {
  return request({
    url: '/category/CategoryClass/' + categoryId,
    method: 'delete'
  })
}
