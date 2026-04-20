from sqlalchemy import DateTime, Column, String, BigInteger, Integer, CHAR

from config.database import Base


class SysGarbageCategory(Base):
    """
    垃圾类别表
    """

    __tablename__ = 'sys_garbage_category'
    __table_args__ = {'comment': '垃圾类别表'}

    category_id = Column(BigInteger, primary_key=True, autoincrement=True, nullable=False, comment='分类ID')
    category_code = Column(String(50), nullable=False, comment='分类编码（如recyclable）')
    category_name = Column(String(100), nullable=False, comment='分类名称（如可回收物）')
    sort = Column(Integer, nullable=True, comment='排序')
    status = Column(CHAR(1), nullable=True, comment='状态（0正常 1停用）')
    del_flag = Column(CHAR(1), nullable=True, comment='删除标志（0存在 2删除）')
    create_by = Column(String(64), nullable=True, comment='创建者')
    create_time = Column(DateTime, nullable=True, comment='创建时间')
    update_by = Column(String(64), nullable=True, comment='更新者')
    update_time = Column(DateTime, nullable=True, comment='更新时间')
    remark = Column(String(500), nullable=True, comment='备注')



