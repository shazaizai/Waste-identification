"""
数据库连接管理模块

此模块提供数据库连接相关功能：
1. get_db(): 依赖注入函数，为每个请求提供独立的数据库会话
2. init_create_table(): 应用启动时初始化数据库表结构

使用方式：
- 在FastAPI路由函数中通过 `db: AsyncSession = Depends(get_db)` 获取数据库会话
- 应用启动时自动调用 init_create_table() 创建所有表
"""
from collections.abc import AsyncGenerator

from sqlalchemy.ext.asyncio import AsyncSession

from config.database import AsyncSessionLocal, Base, async_engine
from utils.log_util import logger


async def get_db() -> AsyncGenerator[AsyncSession, None]:
    """
    数据库会话依赖注入函数

    每一个请求处理完毕后会自动关闭当前连接，不同的请求使用不同的连接
    通过 `db: AsyncSession = Depends(get_db)` 在路由函数中使用

    :return: 异步数据库会话对象
    """
    async with AsyncSessionLocal() as current_db:
        yield current_db


async def init_create_table() -> None:
    """
    应用启动时初始化数据库连接

    :return:
    """
    logger.info('🔎 初始化数据库连接...')
    async with async_engine.begin() as conn:
        await conn.run_sync(Base.metadata.create_all)
    logger.info('✅️ 数据库连接成功')
