from datetime import datetime
from typing import Optional, Union

from pydantic import BaseModel, ConfigDict, Field
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import NotBlank




class CategoryclassModel(BaseModel):
    """
    垃圾类别表对应pydantic模型
    """
    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True)

    category_id: Optional[int] = Field(default=None, description='分类ID')
    category_code: Optional[str] = Field(default=None, description='分类编码（如recyclable）')
    category_name: Optional[str] = Field(default=None, description='分类名称（如可回收物）')
    sort: Optional[int] = Field(default=None, description='排序')
    status: Optional[str] = Field(default=None, description='状态（0正常 1停用）')
    del_flag: Optional[str] = Field(default=None, description='删除标志（0存在 2删除）')
    create_by: Optional[str] = Field(default=None, description='创建者')
    create_time: Optional[datetime] = Field(default=None, description='创建时间')
    update_by: Optional[str] = Field(default=None, description='更新者')
    update_time: Optional[datetime] = Field(default=None, description='更新时间')
    remark: Optional[str] = Field(default=None, description='备注')

    @NotBlank(field_name='category_code', message='分类编码不能为空')
    def get_category_code(self) -> Union[str, None]:
        return self.category_code

    @NotBlank(field_name='category_name', message='分类名称不能为空')
    def get_category_name(self) -> Union[str, None]:
        return self.category_name


    def validate_fields(self) -> None:
        self.get_category_code()
        self.get_category_name()




class CategoryclassQueryModel(CategoryclassModel):
    """
    垃圾类别不分页查询模型
    """
    pass


class CategoryclassPageQueryModel(CategoryclassQueryModel):
    """
    垃圾类别分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class DeleteCategoryclassModel(BaseModel):
    """
    删除垃圾类别模型
    """

    model_config = ConfigDict(alias_generator=to_camel)

    category_ids: str = Field(description='需要删除的分类ID')
