"""
垃圾类别管理模块控制器

此模块提供垃圾类别管理相关的API接口：
1. GET /category/CategoryClass/list - 获取垃圾类别分页列表接口
2. POST /category/CategoryClass - 新增垃圾类别接口
3. PUT /category/CategoryClass - 编辑垃圾类别接口
4. DELETE /category/CategoryClass/{category_ids} - 删除垃圾类别接口
5. GET /category/CategoryClass/{category_id} - 获取垃圾类别详情接口
6. POST /category/CategoryClass/export - 导出垃圾类别列表接口

支持垃圾类别的CRUD操作和数据导入导出功能，为垃圾分类预测提供类别数据支持
"""
from datetime import datetime
from typing import Annotated

from fastapi import Form, Path, Query, Request, Response
from fastapi.responses import StreamingResponse
from pydantic_validation_decorator import ValidateFields
from sqlalchemy.ext.asyncio import AsyncSession

from common.annotation.log_annotation import Log
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import CurrentUserDependency, PreAuthDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from common.vo import DataResponseModel, PageResponseModel, ResponseBaseModel
from module_admin.entity.vo.user_vo import CurrentUserModel
from module_category.category.service.CategoryClass_service import CategoryclassService
from module_category.category.entity.vo.CategoryClass_vo import DeleteCategoryclassModel, CategoryclassModel, CategoryclassPageQueryModel
from utils.common_util import bytes2file_response
from utils.log_util import logger
from utils.response_util import ResponseUtil


CategoryClass_controller = APIRouterPro(
    prefix='/category/CategoryClass', order_num=50, tags=['垃圾类别'], dependencies=[PreAuthDependency()]
)


@CategoryClass_controller.get(
    '/list',
    summary='获取垃圾类别分页列表接口',
    description='用于获取垃圾类别分页列表',
    response_model=PageResponseModel[CategoryclassModel],
    dependencies=[UserInterfaceAuthDependency('category:CategoryClass:list')],
)
async def get_category_CategoryClass_list(
    request: Request,
CategoryClass_page_query: Annotated[CategoryclassPageQueryModel, Query()],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取分页数据
    CategoryClass_page_query_result = await CategoryclassService.get_CategoryClass_list_services(query_db, CategoryClass_page_query, is_page=True)
    logger.info('获取成功')

    return ResponseUtil.success(model_content=CategoryClass_page_query_result)


@CategoryClass_controller.post(
    '',
    summary='新增垃圾类别接口',
    description='用于新增垃圾类别',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('category:CategoryClass:add')],
)
@ValidateFields(validate_model='add_CategoryClass')
@Log(title='垃圾类别', business_type=BusinessType.INSERT)
async def add_category_CategoryClass(
    request: Request,
    add_CategoryClass: CategoryclassModel,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    add_CategoryClass.create_by = current_user.user.user_name
    add_CategoryClass.create_time = datetime.now()
    add_CategoryClass.update_by = current_user.user.user_name
    add_CategoryClass.update_time = datetime.now()
    add_CategoryClass_result = await CategoryclassService.add_CategoryClass_services(query_db, add_CategoryClass)
    logger.info(add_CategoryClass_result.message)

    return ResponseUtil.success(msg=add_CategoryClass_result.message)


@CategoryClass_controller.put(
    '',
    summary='编辑垃圾类别接口',
    description='用于编辑垃圾类别',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('category:CategoryClass:edit')],
)
@ValidateFields(validate_model='edit_CategoryClass')
@Log(title='垃圾类别', business_type=BusinessType.UPDATE)
async def edit_category_CategoryClass(
    request: Request,
    edit_CategoryClass: CategoryclassModel,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    edit_CategoryClass.update_by = current_user.user.user_name
    edit_CategoryClass.update_time = datetime.now()
    edit_CategoryClass_result = await CategoryclassService.edit_CategoryClass_services(query_db, edit_CategoryClass)
    logger.info(edit_CategoryClass_result.message)

    return ResponseUtil.success(msg=edit_CategoryClass_result.message)


@CategoryClass_controller.delete(
    '/{category_ids}',
    summary='删除垃圾类别接口',
    description='用于删除垃圾类别',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('category:CategoryClass:remove')],
)
@Log(title='垃圾类别', business_type=BusinessType.DELETE)
async def delete_category_CategoryClass(
    request: Request,
    category_ids: Annotated[str, Path(description='需要删除的分类ID')],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    delete_CategoryClass = DeleteCategoryclassModel(categoryIds=category_ids)
    delete_CategoryClass_result = await CategoryclassService.delete_CategoryClass_services(query_db, delete_CategoryClass)
    logger.info(delete_CategoryClass_result.message)

    return ResponseUtil.success(msg=delete_CategoryClass_result.message)


@CategoryClass_controller.get(
    '/{category_id}',
    summary='获取垃圾类别详情接口',
    description='用于获取指定垃圾类别的详细信息',
    response_model=DataResponseModel[CategoryclassModel],
    dependencies=[UserInterfaceAuthDependency('category:CategoryClass:query')]
)
async def query_detail_category_CategoryClass(
    request: Request,
    category_id: Annotated[int, Path(description='分类ID')],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    CategoryClass_detail_result = await CategoryclassService.CategoryClass_detail_services(query_db, category_id)
    logger.info(f'获取category_id为{category_id}的信息成功')

    return ResponseUtil.success(data=CategoryClass_detail_result)


@CategoryClass_controller.post(
    '/export',
    summary='导出垃圾类别列表接口',
    description='用于导出当前符合查询条件的垃圾类别列表数据',
    response_class=StreamingResponse,
    responses={
        200: {
            'description': '流式返回垃圾类别列表excel文件',
            'content': {
                'application/octet-stream': {},
            },
        }
    },
    dependencies=[UserInterfaceAuthDependency('category:CategoryClass:export')],
)
@Log(title='垃圾类别', business_type=BusinessType.EXPORT)
async def export_category_CategoryClass_list(
    request: Request,
    CategoryClass_page_query: Annotated[CategoryclassPageQueryModel, Form()],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取全量数据
    CategoryClass_query_result = await CategoryclassService.get_CategoryClass_list_services(query_db, CategoryClass_page_query, is_page=False)
    CategoryClass_export_result = await CategoryclassService.export_CategoryClass_list_services(CategoryClass_query_result)
    logger.info('导出成功')

    return ResponseUtil.streaming(data=bytes2file_response(CategoryClass_export_result))
