"""
日志工具模块

此模块使用loguru库提供统一的日志记录功能：
1. 配置日志输出格式（包含时间、trace_id、级别、位置信息）
2. 同时输出到控制台和文件
3. 文件日志按大小轮换（50MB）
4. 支持trace_id追踪（用于链路追踪）
5. 日志文件自动压缩（zip格式）

日志格式说明：
- 时间：绿色显示，精确到毫秒
- trace_id：青色显示，用于链路追踪
- 级别：8位对齐显示
- 位置：模块名:函数名:行号
- 消息：日志内容

使用方式：
```python
from utils.log_util import logger
logger.info('信息日志')
logger.warning('警告日志')
logger.error('错误日志')
logger.exception('异常日志')
```
"""
import os
import sys
import time

from loguru import logger as _logger
from loguru._logger import Logger

from middlewares.trace_middleware import TraceCtx


class LoggerInitializer:
    """
    日志初始化器，负责配置loguru日志系统
    """

    def __init__(self) -> None:
        self.log_path = os.path.join(os.getcwd(), 'logs')
        self.__ensure_log_directory_exists()
        self.log_path_error = os.path.join(self.log_path, f'{time.strftime("%Y-%m-%d")}_error.log')

    def __ensure_log_directory_exists(self) -> None:
        """
        确保日志目录存在，如果不存在则创建
        """
        if not os.path.exists(self.log_path):
            os.mkdir(self.log_path)

    @staticmethod
    def __filter(log: dict) -> dict:
        """
        自定义日志过滤器，为每条日志添加trace_id用于链路追踪
        """
        log['trace_id'] = TraceCtx.get_id()
        return log

    def init_log(self) -> Logger:
        """
        初始化日志配置

        :return: 配置好的loguru logger实例
        """
        # 自定义日志格式
        format_str = (
            '<green>{time:YYYY-MM-DD HH:mm:ss.SSS}</green> | '
            '<cyan>{trace_id}</cyan> | '
            '<level>{level: <8}</level> | '
            '<cyan>{name}</cyan>:<cyan>{function}</cyan>:<cyan>{line}</cyan> - '
            '<level>{message}</level>'
        )
        _logger.remove()
        # 移除后重新添加sys.stderr, 目的: 控制台输出与文件日志内容和结构一致
        _logger.add(sys.stderr, filter=self.__filter, format=format_str, enqueue=True)
        _logger.add(
            self.log_path_error,
            filter=self.__filter,
            format=format_str,
            rotation='50MB',
            encoding='utf-8',
            enqueue=True,
            compression='zip',
        )

        return _logger


# 初始化日志处理器（单例模式）
log_initializer = LoggerInitializer()
logger = log_initializer.init_log()
