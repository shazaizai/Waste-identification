from typing import Any, Union

from sqlalchemy import delete, select, update, func
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_category.categoryClassification.entity.do.categoryClassification_do import SysGarbageRecord
from module_category.categoryClassification.entity.vo.categoryClassification_vo import CategoryclassificationModel, CategoryclassificationPageQueryModel
from utils.page_util import PageUtil


class CategoryclassificationDao:
    """
    垃圾分类模块数据库操作层
    """

    @classmethod
    async def get_categoryClassification_detail_by_id(cls, db: AsyncSession, record_id: int) -> Union[SysGarbageRecord, None]:
        """
        根据记录ID获取垃圾分类详细信息

        :param db: orm对象
        :param record_id: 记录ID
        :return: 垃圾分类信息对象
        """
        categoryClassification_info = (
            (
                await db.execute(
                    select(SysGarbageRecord)
                    .where(
                        SysGarbageRecord.record_id == record_id
                    )
                )
            )
            .scalars()
            .first()
        )

        return categoryClassification_info

    @classmethod
    async def get_categoryClassification_detail_by_info(cls, db: AsyncSession, categoryClassification: CategoryclassificationModel) -> Union[SysGarbageRecord, None]:
        """
        根据垃圾分类参数获取垃圾分类信息

        :param db: orm对象
        :param categoryClassification: 垃圾分类参数对象
        :return: 垃圾分类信息对象
        """
        categoryClassification_info = (
            (
                await db.execute(
                    select(SysGarbageRecord).where(
                    )
                )
            )
            .scalars()
            .first()
        )

        return categoryClassification_info

    @classmethod
    async def get_categoryClassification_list(
        cls, db: AsyncSession, query_object: CategoryclassificationPageQueryModel, is_page: bool = False
    ) -> Union[PageModel, list[dict[str, Any]]]:
        """
        根据查询参数获取垃圾分类列表信息

        :param db: orm对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 垃圾分类列表信息对象
        """
        query = (
            select(SysGarbageRecord)
            .where(
                SysGarbageRecord.category_id == query_object.category_id if query_object.category_id else True,
                SysGarbageRecord.image_url == query_object.image_url if query_object.image_url else True,
                SysGarbageRecord.status == query_object.status if query_object.status else True,
                SysGarbageRecord.upload_user_id == query_object.upload_user_id if query_object.upload_user_id else True,
                SysGarbageRecord.upload_time == query_object.upload_time if query_object.upload_time else True,
                SysGarbageRecord.process_user_id == query_object.process_user_id if query_object.process_user_id else True,
                SysGarbageRecord.process_time == query_object.process_time if query_object.process_time else True,
            )
            .order_by(SysGarbageRecord.record_id)
            .distinct()
        )
        categoryClassification_list: Union[PageModel, list[dict[str, Any]]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return categoryClassification_list

    @classmethod
    async def get_garbage_total_count_dao(cls, db: AsyncSession) -> int:
        """
        获取垃圾总数

        :param db: orm对象
        :return: 垃圾总数
        """
        result = await db.execute(
            select(func.count(SysGarbageRecord.record_id))
        )
        return result.scalar() or 0

    @classmethod
    async def get_garbage_processed_count_dao(cls, db: AsyncSession) -> int:
        """
        获取已处理垃圾数量

        :param db: orm对象
        :return: 已处理垃圾数量
        """
        result = await db.execute(
            select(func.count(SysGarbageRecord.record_id))
            .where(SysGarbageRecord.status == '1')
        )
        return result.scalar() or 0

    @classmethod
    async def add_categoryClassification_dao(cls, db: AsyncSession, categoryClassification: CategoryclassificationModel) -> SysGarbageRecord:
        """
        新增垃圾分类数据库操作

        :param db: orm对象
        :param categoryClassification: 垃圾分类对象
        :return:
        """
        db_categoryClassification = SysGarbageRecord(**categoryClassification.model_dump(exclude={}))
        db.add(db_categoryClassification)
        await db.flush()

        return db_categoryClassification

    @classmethod
    async def edit_categoryClassification_dao(cls, db: AsyncSession, categoryClassification: dict) -> None:
        """
        编辑垃圾分类数据库操作

        :param db: orm对象
        :param categoryClassification: 需要更新的垃圾分类字典
        :return:
        """
        await db.execute(update(SysGarbageRecord), [categoryClassification])

    @classmethod
    async def delete_categoryClassification_dao(cls, db: AsyncSession, categoryClassification: CategoryclassificationModel) -> None:
        """
        删除垃圾分类数据库操作

        :param db: orm对象
        :param categoryClassification: 垃圾分类对象
        :return:
        """
        await db.execute(delete(SysGarbageRecord).where(SysGarbageRecord.record_id.in_([categoryClassification.record_id])))

