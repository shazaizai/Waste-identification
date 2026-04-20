"""
垃圾分类管理模块控制器

此模块提供垃圾分类管理相关的API接口：
1. GET /categoryClassification/categoryClassification/stats - 获取垃圾统计数据接口
2. GET /categoryClassification/categoryClassification/list - 获取垃圾分类分页列表接口
3. POST /categoryClassification/categoryClassification - 新增垃圾分类接口
4. PUT /categoryClassification/categoryClassification - 编辑垃圾分类接口
5. DELETE /categoryClassification/categoryClassification/{record_ids} - 删除垃圾分类接口
6. GET /categoryClassification/categoryClassification/{record_id} - 获取垃圾分类详情接口
7. POST /categoryClassification/categoryClassification/export - 导出垃圾分类列表接口
8. POST /categoryClassification/categoryClassification/predict - 垃圾图片预测接口

核心功能：
- 垃圾分类记录的CRUD操作
- 垃圾统计数据查询
- 基于ResNet50模型的垃圾图片智能分类预测
"""
from datetime import datetime
from typing import Annotated

from fastapi import Form, Path, Query, Request, Response, UploadFile, File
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
from module_category.categoryClassification.service.categoryClassification_service import CategoryclassificationService
from module_category.categoryClassification.entity.vo.categoryClassification_vo import DeleteCategoryclassificationModel, CategoryclassificationModel, CategoryclassificationPageQueryModel
from utils.common_util import bytes2file_response
from utils.log_util import logger
from utils.response_util import ResponseUtil


categoryClassification_controller = APIRouterPro(
    prefix='/categoryClassification/categoryClassification', order_num=50, tags=['垃圾分类'], dependencies=[PreAuthDependency()]
)


@categoryClassification_controller.get(
    '/stats',
    summary='获取垃圾统计数据接口',
    description='用于获取垃圾统计数据',
    response_model=DataResponseModel,
    dependencies=[UserInterfaceAuthDependency('categoryClassification:categoryClassification:list')],
)
async def get_garbage_stats(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    stats_result = await CategoryclassificationService.get_garbage_stats_services(query_db)
    logger.info('获取垃圾统计数据成功')
    return ResponseUtil.success(data=stats_result)


@categoryClassification_controller.get(
    '/list',
    summary='获取垃圾分类分页列表接口',
    description='用于获取垃圾分类分页列表',
    response_model=PageResponseModel[CategoryclassificationModel],
    dependencies=[UserInterfaceAuthDependency('categoryClassification:categoryClassification:list')],
)
async def get_categoryClassification_categoryClassification_list(
    request: Request,
categoryClassification_page_query: Annotated[CategoryclassificationPageQueryModel, Query()],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取分页数据
    categoryClassification_page_query_result = await CategoryclassificationService.get_categoryClassification_list_services(query_db, categoryClassification_page_query, is_page=True)
    logger.info('获取成功')

    return ResponseUtil.success(model_content=categoryClassification_page_query_result)


@categoryClassification_controller.post(
    '',
    summary='新增垃圾分类接口',
    description='用于新增垃圾分类',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('categoryClassification:categoryClassification:add')],
)
@ValidateFields(validate_model='add_categoryClassification')
@Log(title='垃圾分类', business_type=BusinessType.INSERT)
async def add_categoryClassification_categoryClassification(
    request: Request,
    add_categoryClassification: CategoryclassificationModel,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    add_categoryClassification.create_by = current_user.user.user_name
    add_categoryClassification.create_time = datetime.now()
    add_categoryClassification.update_by = current_user.user.user_name
    add_categoryClassification.update_time = datetime.now()
    add_categoryClassification_result = await CategoryclassificationService.add_categoryClassification_services(query_db, add_categoryClassification)
    logger.info(add_categoryClassification_result.message)

    return ResponseUtil.success(msg=add_categoryClassification_result.message)


@categoryClassification_controller.put(
    '',
    summary='编辑垃圾分类接口',
    description='用于编辑垃圾分类',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('categoryClassification:categoryClassification:edit')],
)
@ValidateFields(validate_model='edit_categoryClassification')
@Log(title='垃圾分类', business_type=BusinessType.UPDATE)
async def edit_categoryClassification_categoryClassification(
    request: Request,
    edit_categoryClassification: CategoryclassificationModel,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    edit_categoryClassification.update_by = current_user.user.user_name
    edit_categoryClassification.update_time = datetime.now()
    edit_categoryClassification_result = await CategoryclassificationService.edit_categoryClassification_services(query_db, edit_categoryClassification)
    logger.info(edit_categoryClassification_result.message)

    return ResponseUtil.success(msg=edit_categoryClassification_result.message)


@categoryClassification_controller.delete(
    '/{record_ids}',
    summary='删除垃圾分类接口',
    description='用于删除垃圾分类',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('categoryClassification:categoryClassification:remove')],
)
@Log(title='垃圾分类', business_type=BusinessType.DELETE)
async def delete_categoryClassification_categoryClassification(
    request: Request,
    record_ids: Annotated[str, Path(description='需要删除的记录ID')],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    delete_categoryClassification = DeleteCategoryclassificationModel(recordIds=record_ids)
    delete_categoryClassification_result = await CategoryclassificationService.delete_categoryClassification_services(query_db, delete_categoryClassification)
    logger.info(delete_categoryClassification_result.message)

    return ResponseUtil.success(msg=delete_categoryClassification_result.message)


@categoryClassification_controller.get(
    '/{record_id}',
    summary='获取垃圾分类详情接口',
    description='用于获取指定垃圾分类的详细信息',
    response_model=DataResponseModel[CategoryclassificationModel],
    dependencies=[UserInterfaceAuthDependency('categoryClassification:categoryClassification:query')]
)
async def query_detail_categoryClassification_categoryClassification(
    request: Request,
    record_id: Annotated[int, Path(description='记录ID')],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    categoryClassification_detail_result = await CategoryclassificationService.categoryClassification_detail_services(query_db, record_id)
    logger.info(f'获取record_id为{record_id}的信息成功')

    return ResponseUtil.success(data=categoryClassification_detail_result)


@categoryClassification_controller.post(
    '/export',
    summary='导出垃圾分类列表接口',
    description='用于导出当前符合查询条件的垃圾分类列表数据',
    response_class=StreamingResponse,
    responses={
        200: {
            'description': '流式返回垃圾分类列表excel文件',
            'content': {
                'application/octet-stream': {},
            },
        }
    },
    dependencies=[UserInterfaceAuthDependency('categoryClassification:categoryClassification:export')],
)
@Log(title='垃圾分类', business_type=BusinessType.EXPORT)
async def export_categoryClassification_categoryClassification_list(
    request: Request,
    categoryClassification_page_query: Annotated[CategoryclassificationPageQueryModel, Form()],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取全量数据
    categoryClassification_query_result = await CategoryclassificationService.get_categoryClassification_list_services(query_db, categoryClassification_page_query, is_page=False)
    categoryClassification_export_result = await CategoryclassificationService.export_categoryClassification_list_services(categoryClassification_query_result)
    logger.info('导出成功')

    return ResponseUtil.streaming(data=bytes2file_response(categoryClassification_export_result))


@categoryClassification_controller.post(
    '/predict',
    summary='垃圾图片预测接口',
    description='用于上传垃圾图片并返回预测类别',
    response_model=DataResponseModel,
    dependencies=[UserInterfaceAuthDependency('categoryClassification:categoryClassification:add')],
)
@Log(title='垃圾图片预测', business_type=BusinessType.OTHER)
async def predict_garbage_category(
    request: Request,
    file: Annotated[UploadFile, File(description='垃圾图片文件')],
) -> Response:
    image_bytes = await file.read()
    prediction_result = await CategoryclassificationService.predict_garbage_category_services(image_bytes)
    logger.info('预测成功')
    return ResponseUtil.success(data=prediction_result)
