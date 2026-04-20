/**
 * 通用模块API
 * 
 * 此模块提供通用功能相关的前端API调用：
 * 1. uploadFile - 文件上传
 */
import request from '@/utils/request'

/**
 * 文件上传
 * 
 * @param {File} file - 要上传的文件
 * @returns {Promise} - 上传结果
 */
export function uploadFile(file) {
  const formData = new FormData()
  formData.append('file', file)
  return request({
    url: '/common/upload',
    method: 'post',
    data: formData,
    headers: {
      'Content-Type': 'multipart/form-data'
    }
  })
}
