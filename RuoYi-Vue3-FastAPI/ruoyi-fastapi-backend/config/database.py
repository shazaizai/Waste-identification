"""
数据库连接配置模块

此模块负责配置数据库连接：
1. 根据配置动态生成数据库连接URL（支持MySQL和PostgreSQL）
2. 创建异步数据库引擎（async_engine）
3. 创建异步会话工厂（AsyncSessionLocal）
4. 定义SQLAlchemy基类（Base）

支持两种数据库类型：MySQL（使用asyncmy驱动）和PostgreSQL（使用asyncpg驱动）
"""
from urllib.parse import quote_plus

from sqlalchemy.ext.asyncio import AsyncAttrs, async_sessionmaker, create_async_engine
from sqlalchemy.orm import DeclarativeBase

from config.env import DataBaseConfig

# 根据数据库类型生成对应的连接URL
ASYNC_SQLALCHEMY_DATABASE_URL = (
    f'mysql+asyncmy://{DataBaseConfig.db_username}:{quote_plus(DataBaseConfig.db_password)}@'
    f'{DataBaseConfig.db_host}:{DataBaseConfig.db_port}/{DataBaseConfig.db_database}'
)
if DataBaseConfig.db_type == 'postgresql':
    ASYNC_SQLALCHEMY_DATABASE_URL = (
        f'postgresql+asyncpg://{DataBaseConfig.db_username}:{quote_plus(DataBaseConfig.db_password)}@'
        f'{DataBaseConfig.db_host}:{DataBaseConfig.db_port}/{DataBaseConfig.db_database}'
    )

# 创建异步数据库引擎
async_engine = create_async_engine(
    ASYNC_SQLALCHEMY_DATABASE_URL,
    echo=DataBaseConfig.db_echo,
    max_overflow=DataBaseConfig.db_max_overflow,
    pool_size=DataBaseConfig.db_pool_size,
    pool_recycle=DataBaseConfig.db_pool_recycle,
    pool_timeout=DataBaseConfig.db_pool_timeout,
)
# 创建异步会话工厂
AsyncSessionLocal = async_sessionmaker(autocommit=False, autoflush=False, bind=async_engine)


class Base(AsyncAttrs, DeclarativeBase):
    """
    SQLAlchemy基础模型类

    所有数据库实体模型都应继承此类，提供异步属性支持
    """
    pass
