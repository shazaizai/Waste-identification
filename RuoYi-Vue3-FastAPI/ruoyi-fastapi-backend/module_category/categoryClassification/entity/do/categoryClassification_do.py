from sqlalchemy import String, DateTime, Column, BigInteger, CHAR

from config.database import Base


class SysGarbageRecord(Base):
    """
    垃圾分类表
    """

    __tablename__ = 'sys_garbage_record'
    __table_args__ = {'comment': '垃圾记录表'}

    record_id = Column(BigInteger, primary_key=True, autoincrement=True, nullable=False, comment='记录ID')
    category_id = Column(BigInteger, nullable=False, comment='垃圾类别ID（关联sys_garbage_category）')
    image_url = Column(String(500), nullable=False, comment='垃圾图片路径（建议存服务器路径，而非Base64）')
    status = Column(CHAR(1), nullable=False, comment='处理状态（0待处理 1已处理）')
    upload_user_id = Column(BigInteger, nullable=False, comment='上传用户ID（关联sys_user）')
    upload_time = Column(DateTime, nullable=False, comment='上传时间')
    process_user_id = Column(BigInteger, nullable=True, comment='处理用户ID（关联sys_user）')
    process_time = Column(DateTime, nullable=True, comment='处理时间')
    del_flag = Column(CHAR(1), nullable=True, comment='删除标志（0存在 2删除）')
    create_by = Column(String(64), nullable=True, comment='创建者')
    create_time = Column(DateTime, nullable=True, comment='创建时间')
    update_by = Column(String(64), nullable=True, comment='更新者')
    update_time = Column(DateTime, nullable=True, comment='更新时间')
    remark = Column(String(500), nullable=True, comment='备注')



