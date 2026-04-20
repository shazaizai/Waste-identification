/**
 * 部门管理模块API
 * 
 * 此模块提供部门管理相关的前端API调用：
 * 1. listDept - 查询部门列表
 * 2. listDeptExcludeChild - 查询部门列表（排除指定节点及子节点）
 * 3. getDept - 查询部门详细信息
 * 4. addDept - 新增部门
 * 5. updateDept - 修改部门
 * 6. delDept - 删除部门
 */
import request from '@/utils/request'

/**
 * 查询部门列表
 * 
 * @param {object} query - 查询参数
 * @returns {Promise} - 部门列表
 */
export function listDept(query) {
  return request({
    url: '/system/dept/list',
    method: 'get',
    params: query
  })
}

// 查询部门列表（排除节点）
export function listDeptExcludeChild(deptId) {
  return request({
    url: '/system/dept/list/exclude/' + deptId,
    method: 'get'
  })
}

// 查询部门详细
export function getDept(deptId) {
  return request({
    url: '/system/dept/' + deptId,
    method: 'get'
  })
}

// 新增部门
export function addDept(data) {
  return request({
    url: '/system/dept',
    method: 'post',
    data: data
  })
}

// 修改部门
export function updateDept(data) {
  return request({
    url: '/system/dept',
    method: 'put',
    data: data
  })
}

// 删除部门
export function delDept(deptId) {
  return request({
    url: '/system/dept/' + deptId,
    method: 'delete'
  })
}