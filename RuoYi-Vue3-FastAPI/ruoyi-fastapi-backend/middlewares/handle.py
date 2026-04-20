"""
全局中间件注册模块

此模块负责注册FastAPI应用的所有中间件：
1. context_middleware: 请求上下文清理中间件
2. cors_middleware: 跨域资源共享中间件（处理CORS）
3. gzip_middleware: Gzip压缩中间件（减少响应体积）
4. trace_middleware: 请求追踪中间件（链路追踪）

中间件按顺序注册，每个中间件处理特定的请求/响应逻辑
"""
from fastapi import FastAPI

from middlewares.context_middleware import add_context_cleanup_middleware
from middlewares.cors_middleware import add_cors_middleware
from middlewares.gzip_middleware import add_gzip_middleware
from middlewares.trace_middleware import add_trace_middleware


def handle_middleware(app: FastAPI) -> None:
    """
    注册全局中间件到FastAPI应用

    :param app: FastAPI应用实例
    """
    # 加载上下文清理中间件
    add_context_cleanup_middleware(app)
    # 加载跨域中间件
    add_cors_middleware(app)
    # 加载gzip压缩中间件
    add_gzip_middleware(app)
    # 加载trace中间件
    add_trace_middleware(app)
