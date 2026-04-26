import request from "@/utils/request";

export const getList = (params: Record<string, unknown>) =>
  request({
    url: "/api/login-manage/list",
    method: "get",
    params,
  });

export const exportList = (data: Record<string, unknown>) =>
  request({
    url: "/api/login-manage/export",
    method: "post",
    data,
  });
