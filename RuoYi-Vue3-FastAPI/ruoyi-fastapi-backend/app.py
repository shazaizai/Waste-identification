"""
应用启动入口文件

此文件是RuoYi-FastAPI项目的启动入口，负责：
1. 导入FastAPI应用创建工厂函数
2. 创建应用实例
3. 使用uvicorn启动服务

项目采用若依框架架构，包含系统管理、垃圾分类等核心模块
"""
import uvicorn

from config.env import AppConfig
from server import create_app

app = create_app()

if __name__ == '__main__':
    uvicorn.run(
        app='app:app',
        host=AppConfig.app_host,
        port=AppConfig.app_port,
        root_path=AppConfig.app_root_path,
        reload=AppConfig.app_reload,
    )
