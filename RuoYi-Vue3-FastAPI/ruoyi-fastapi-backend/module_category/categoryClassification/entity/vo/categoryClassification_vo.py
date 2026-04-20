from datetime import datetime
from typing import Optional, Union

from pydantic import BaseModel, ConfigDict, Field
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import NotBlank




class CategoryclassificationModel(BaseModel):
    """
    垃圾分类表对应pydantic模型
    """
    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True)

    record_id: Optional[int] = Field(default=None, description='记录ID')
    category_id: Optional[int] = Field(default=None, description='垃圾类别ID（关联sys_garbage_category）')
    image_url: Optional[str] = Field(default=None, description='垃圾图片路径（建议存服务器路径，而非Base64）')
    status: Optional[str] = Field(default=None, description='处理状态（0待处理 1已处理）')
    upload_user_id: Optional[int] = Field(default=None, description='上传用户ID（关联sys_user）')
    upload_time: Optional[datetime] = Field(default=None, description='上传时间')
    process_user_id: Optional[int] = Field(default=None, description='处理用户ID（关联sys_user）')
    process_time: Optional[datetime] = Field(default=None, description='处理时间')
    del_flag: Optional[str] = Field(default=None, description='删除标志（0存在 2删除）')
    create_by: Optional[str] = Field(default=None, description='创建者')
    create_time: Optional[datetime] = Field(default=None, description='创建时间')
    update_by: Optional[str] = Field(default=None, description='更新者')
    update_time: Optional[datetime] = Field(default=None, description='更新时间')
    remark: Optional[str] = Field(default=None, description='备注')

    @NotBlank(field_name='category_id', message='垃圾类别ID不能为空')
    def get_category_id(self) -> Union[int, None]:
        return self.category_id

    @NotBlank(field_name='image_url', message='垃圾图片路径不能为空')
    def get_image_url(self) -> Union[str, None]:
        return self.image_url

    @NotBlank(field_name='status', message='处理状态不能为空')
    def get_status(self) -> Union[str, None]:
        return self.status

    @NotBlank(field_name='upload_user_id', message='上传用户ID不能为空')
    def get_upload_user_id(self) -> Union[int, None]:
        return self.upload_user_id

    @NotBlank(field_name='upload_time', message='上传时间不能为空')
    def get_upload_time(self) -> Union[datetime, None]:
        return self.upload_time


    def validate_fields(self) -> None:
        self.get_category_id()
        self.get_image_url()
        self.get_status()
        self.get_upload_user_id()
        self.get_upload_time()




class CategoryclassificationQueryModel(CategoryclassificationModel):
    """
    垃圾分类不分页查询模型
    """
    pass


class CategoryclassificationPageQueryModel(CategoryclassificationQueryModel):
    """
    垃圾分类分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class DeleteCategoryclassificationModel(BaseModel):
    """
    删除垃圾分类模型
    """

    model_config = ConfigDict(alias_generator=to_camel)

    record_ids: str = Field(description='需要删除的记录ID')
