import request from '@/utils/request'

export const getList = (params: Record<string, unknown>) =>
  request({
    url: '/api/report/daily/list',
    method: 'get',
    params,
  })

export const exportList = (data: Record<string, unknown>) =>
  request({
    url: '/api/report/daily/export',
    method: 'post',
    data,
  })
