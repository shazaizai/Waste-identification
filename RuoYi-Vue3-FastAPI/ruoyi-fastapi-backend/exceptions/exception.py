"""
自定义异常模块

此模块定义了系统中使用的各种自定义异常类：
1. LoginException: 登录相关异常（如用户名密码错误、验证码错误等）
2. AuthException: 令牌认证异常（如token过期、无效token等）
3. PermissionException: 权限不足异常（如无接口访问权限）
4. ServiceException: 服务层异常（严重错误，需要记录日志）
5. ServiceWarning: 服务警告（一般错误，不需要记录错误日志）
6. ModelValidatorException: 模型校验异常（数据校验失败）

所有异常都包含data和message两个属性，便于传递错误信息
"""
from typing import Optional


class LoginException(Exception):
    """
    自定义登录异常 - 用于登录失败场景
    如：用户名或密码错误、验证码错误、用户被禁用等
    """

    def __init__(self, data: Optional[str] = None, message: Optional[str] = None) -> None:
        self.data = data
        self.message = message


class AuthException(Exception):
    """
    自定义令牌异常AuthException
    """

    def __init__(self, data: Optional[str] = None, message: Optional[str] = None) -> None:
        self.data = data
        self.message = message


class PermissionException(Exception):
    """
    自定义权限异常PermissionException
    """

    def __init__(self, data: Optional[str] = None, message: Optional[str] = None) -> None:
        self.data = data
        self.message = message


class ServiceException(Exception):
    """
    自定义服务异常ServiceException
    """

    def __init__(self, data: Optional[str] = None, message: Optional[str] = None) -> None:
        self.data = data
        self.message = message


class ServiceWarning(Exception):
    """
    自定义服务警告ServiceWarning
    """

    def __init__(self, data: Optional[str] = None, message: Optional[str] = None) -> None:
        self.data = data
        self.message = message


class ModelValidatorException(Exception):
    """
    自定义模型校验异常ModelValidatorException
    """

    def __init__(self, data: Optional[str] = None, message: Optional[str] = None) -> None:
        self.data = data
        self.message = message
