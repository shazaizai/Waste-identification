"""
跨域中间件模块

此模块负责配置跨域资源共享（CORS）中间件，允许前端页面跨域访问后端API：
- 允许的源地址列表
- 允许携带凭证（cookies）
- 允许所有HTTP方法
- 允许所有请求头

解决前端与后端部署在不同域名/端口时的跨域问题
"""
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware


def add_cors_middleware(app: FastAPI) -> None:
    """
    添加跨域中间件到FastAPI应用

    :param app: FastAPI应用实例
    """
    # 允许跨域的前端页面URL列表
    origins = [
        'http://localhost:80',
        'http://127.0.0.1:80',
    ]

    # 配置跨域中间件
    app.add_middleware(
        CORSMiddleware,
        allow_origins=origins,
        allow_credentials=True,
        allow_methods=['*'],
        allow_headers=['*'],
    )
