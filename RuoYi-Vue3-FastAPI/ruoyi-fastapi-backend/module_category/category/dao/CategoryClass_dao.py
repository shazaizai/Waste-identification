from typing import Any, Union

from sqlalchemy import delete, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_category.category.entity.do.CategoryClass_do import SysGarbageCategory
from module_category.category.entity.vo.CategoryClass_vo import CategoryclassModel, CategoryclassPageQueryModel
from utils.page_util import PageUtil


class CategoryclassDao:
    """
    垃圾类别模块数据库操作层
    """

    @classmethod
    async def get_CategoryClass_detail_by_id(cls, db: AsyncSession, category_id: int) -> Union[SysGarbageCategory, None]:
        """
        根据分类ID获取垃圾类别详细信息

        :param db: orm对象
        :param category_id: 分类ID
        :return: 垃圾类别信息对象
        """
        CategoryClass_info = (
            (
                await db.execute(
                    select(SysGarbageCategory)
                    .where(
                        SysGarbageCategory.category_id == category_id
                    )
                )
            )
            .scalars()
            .first()
        )

        return CategoryClass_info

    @classmethod
    async def get_CategoryClass_detail_by_info(cls, db: AsyncSession, CategoryClass: CategoryclassModel) -> Union[SysGarbageCategory, None]:
        """
        根据垃圾类别参数获取垃圾类别信息

        :param db: orm对象
        :param CategoryClass: 垃圾类别参数对象
        :return: 垃圾类别信息对象
        """
        CategoryClass_info = (
            (
                await db.execute(
                    select(SysGarbageCategory).where(
                    )
                )
            )
            .scalars()
            .first()
        )

        return CategoryClass_info

    @classmethod
    async def get_CategoryClass_list(
        cls, db: AsyncSession, query_object: CategoryclassPageQueryModel, is_page: bool = False
    ) -> Union[PageModel, list[dict[str, Any]]]:
        """
        根据查询参数获取垃圾类别列表信息

        :param db: orm对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 垃圾类别列表信息对象
        """
        query = (
            select(SysGarbageCategory)
            .where(
                SysGarbageCategory.category_code == query_object.category_code if query_object.category_code else True,
                SysGarbageCategory.category_name.like(f'%{query_object.category_name}%') if query_object.category_name else True,
                SysGarbageCategory.sort == query_object.sort if query_object.sort else True,
                SysGarbageCategory.status == query_object.status if query_object.status else True,
            )
            .order_by(SysGarbageCategory.category_id)
            .distinct()
        )
        CategoryClass_list: Union[PageModel, list[dict[str, Any]]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return CategoryClass_list

    @classmethod
    async def add_CategoryClass_dao(cls, db: AsyncSession, CategoryClass: CategoryclassModel) -> SysGarbageCategory:
        """
        新增垃圾类别数据库操作

        :param db: orm对象
        :param CategoryClass: 垃圾类别对象
        :return:
        """
        db_CategoryClass = SysGarbageCategory(**CategoryClass.model_dump(exclude={}))
        db.add(db_CategoryClass)
        await db.flush()

        return db_CategoryClass

    @classmethod
    async def edit_CategoryClass_dao(cls, db: AsyncSession, CategoryClass: dict) -> None:
        """
        编辑垃圾类别数据库操作

        :param db: orm对象
        :param CategoryClass: 需要更新的垃圾类别字典
        :return:
        """
        await db.execute(update(SysGarbageCategory), [CategoryClass])

    @classmethod
    async def delete_CategoryClass_dao(cls, db: AsyncSession, CategoryClass: CategoryclassModel) -> None:
        """
        删除垃圾类别数据库操作

        :param db: orm对象
        :param CategoryClass: 垃圾类别对象
        :return:
        """
        await db.execute(delete(SysGarbageCategory).where(SysGarbageCategory.category_id.in_([CategoryClass.category_id])))

