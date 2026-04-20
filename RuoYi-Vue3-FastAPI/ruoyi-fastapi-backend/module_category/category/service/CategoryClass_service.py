from typing import Any, Union

from sqlalchemy.ext.asyncio import AsyncSession

from common.constant import CommonConstant
from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_category.category.dao.CategoryClass_dao import CategoryclassDao
from module_category.category.entity.vo.CategoryClass_vo import DeleteCategoryclassModel, CategoryclassModel, CategoryclassPageQueryModel
from utils.common_util import CamelCaseUtil
from utils.excel_util import ExcelUtil


class CategoryclassService:
    """
    垃圾类别模块服务层
    """

    @classmethod
    async def get_CategoryClass_list_services(
        cls, query_db: AsyncSession, query_object: CategoryclassPageQueryModel, is_page: bool = False
    ) -> Union[PageModel, list[dict[str, Any]]]:
        """
        获取垃圾类别列表信息service

        :param query_db: orm对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 垃圾类别列表信息对象
        """
        CategoryClass_list_result = await CategoryclassDao.get_CategoryClass_list(query_db, query_object, is_page)

        return CategoryClass_list_result


    @classmethod
    async def add_CategoryClass_services(cls, query_db: AsyncSession, page_object: CategoryclassModel) -> CrudResponseModel:
        """
        新增垃圾类别信息service

        :param query_db: orm对象
        :param page_object: 新增垃圾类别对象
        :return: 新增垃圾类别校验结果
        """
        try:
            await CategoryclassDao.add_CategoryClass_dao(query_db, page_object)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def edit_CategoryClass_services(cls, query_db: AsyncSession, page_object: CategoryclassModel) -> CrudResponseModel:
        """
        编辑垃圾类别信息service

        :param query_db: orm对象
        :param page_object: 编辑垃圾类别对象
        :return: 编辑垃圾类别校验结果
        """
        edit_CategoryClass = page_object.model_dump(exclude_unset=True, exclude={'del_flag', 'create_by', 'create_time', })
        CategoryClass_info = await cls.CategoryClass_detail_services(query_db, page_object.category_id)
        if CategoryClass_info.category_id:
            try:
                await CategoryclassDao.edit_CategoryClass_dao(query_db, edit_CategoryClass)
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='更新成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='垃圾类别不存在')

    @classmethod
    async def delete_CategoryClass_services(cls, query_db: AsyncSession, page_object: DeleteCategoryclassModel) -> CrudResponseModel:
        """
        删除垃圾类别信息service

        :param query_db: orm对象
        :param page_object: 删除垃圾类别对象
        :return: 删除垃圾类别校验结果
        """
        if page_object.category_ids:
            category_id_list = page_object.category_ids.split(',')
            try:
                for category_id in category_id_list:
                    await CategoryclassDao.delete_CategoryClass_dao(query_db, CategoryclassModel(categoryId=category_id))
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='删除成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='传入分类ID为空')

    @classmethod
    async def CategoryClass_detail_services(cls, query_db: AsyncSession, category_id: int) -> CategoryclassModel:
        """
        获取垃圾类别详细信息service

        :param query_db: orm对象
        :param category_id: 分类ID
        :return: 分类ID对应的信息
        """
        CategoryClass = await CategoryclassDao.get_CategoryClass_detail_by_id(query_db, category_id=category_id)
        result = CategoryclassModel(**CamelCaseUtil.transform_result(CategoryClass)) if CategoryClass else CategoryclassModel()

        return result

    @staticmethod
    async def export_CategoryClass_list_services(CategoryClass_list: list) -> bytes:
        """
        导出垃圾类别信息service

        :param CategoryClass_list: 垃圾类别信息列表
        :return: 垃圾类别信息对应excel的二进制数据
        """
        # 创建一个映射字典，将英文键映射到中文键
        mapping_dict = {
            'categoryId': '分类ID',
            'categoryCode': '分类编码',
            'categoryName': '分类名称',
            'sort': '排序',
            'status': '状态',
            'delFlag': '删除标志',
            'createBy': '创建者',
            'createTime': '创建时间',
            'updateBy': '更新者',
            'updateTime': '更新时间',
            'remark': '备注',
        }
        binary_data = ExcelUtil.export_list2excel(CategoryClass_list, mapping_dict)

        return binary_data
