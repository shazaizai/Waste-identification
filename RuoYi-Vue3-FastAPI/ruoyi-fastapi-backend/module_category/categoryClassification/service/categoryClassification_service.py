import os
import torch
import torch.nn as nn
from torchvision import transforms, models
from PIL import Image
from typing import Any, Union
from io import BytesIO

from sqlalchemy.ext.asyncio import AsyncSession

from common.constant import CommonConstant
from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_category.categoryClassification.dao.categoryClassification_dao import CategoryclassificationDao
from module_category.categoryClassification.entity.vo.categoryClassification_vo import DeleteCategoryclassificationModel, CategoryclassificationModel, CategoryclassificationPageQueryModel
from utils.common_util import CamelCaseUtil
from utils.excel_util import ExcelUtil


class GarbageClassifier:
    _instance = None
    _model = None
    _class_names = ['Btest', 'cans', 'glass', 'plastic']
    _transform = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super(GarbageClassifier, cls).__new__(cls)
            cls._instance._initialize_model()
        return cls._instance
    
    def _initialize_model(self):
        try:
            device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
            model_path = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))), 
                                      'model', 
                                      'resnet50_garbage_classifier.pth')
            print("*********************************")
            print(f"Model path: {model_path}")
            if os.path.exists(model_path):
                self._model = models.resnet50(pretrained=False)
                num_ftrs = self._model.fc.in_features
                self._model.fc = nn.Linear(num_ftrs, len(self._class_names))
                self._model.load_state_dict(torch.load(model_path, map_location=device))
                self._model = self._model.to(device)
                self._model.eval()
                
                self._transform = transforms.Compose([
                    transforms.Resize(256),
                    transforms.CenterCrop(224),
                    transforms.ToTensor(),
                    transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225])
                ])
        except Exception as e:
            print(f"Model initialization failed: {e}")
    
    def predict(self, image_bytes):
        if self._model is None:
            return {
                'predicted_class': 'unknown',
                'confidence': 0.0,
                'all_probabilities': {}
            }
        
        try:
            device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
            image = Image.open(BytesIO(image_bytes)).convert('RGB')
            input_tensor = self._transform(image).unsqueeze(0).to(device)
            
            with torch.no_grad():
                outputs = self._model(input_tensor)
                probabilities = torch.nn.functional.softmax(outputs, dim=1)
                _, preds = torch.max(outputs, 1)
            
            predicted_class = self._class_names[preds[0]]
            confidence = probabilities[0][preds[0]].item()
            
            all_probabilities = {}
            for i, class_name in enumerate(self._class_names):
                all_probabilities[class_name] = probabilities[0][i].item()
            
            return {
                'predicted_class': predicted_class,
                'confidence': confidence,
                'all_probabilities': all_probabilities
            }
        except Exception as e:
            print(f"Prediction error: {e}")
            return {
                'predicted_class': 'error',
                'confidence': 0.0,
                'all_probabilities': {}
            }


class CategoryclassificationService:
    """
    垃圾分类模块服务层
    """

    @classmethod
    async def get_categoryClassification_list_services(
        cls, query_db: AsyncSession, query_object: CategoryclassificationPageQueryModel, is_page: bool = False
    ) -> Union[PageModel, list[dict[str, Any]]]:
        """
        获取垃圾分类列表信息service

        :param query_db: orm对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 垃圾分类列表信息对象
        """
        categoryClassification_list_result = await CategoryclassificationDao.get_categoryClassification_list(query_db, query_object, is_page)

        return categoryClassification_list_result


    @classmethod
    async def get_garbage_stats_services(cls, query_db: AsyncSession) -> dict:
        """
        获取垃圾统计数据service

        :param query_db: orm对象
        :return: 垃圾统计数据
        """
        try:
            total_count = await CategoryclassificationDao.get_garbage_total_count_dao(query_db)
            processed_count = await CategoryclassificationDao.get_garbage_processed_count_dao(query_db)
            pending_count = total_count - processed_count
            
            return {
                'totalGarbageCount': total_count,
                'processedGarbageCount': processed_count,
                'pendingGarbageCount': pending_count
            }
        except Exception as e:
            raise e

    @classmethod
    async def add_categoryClassification_services(cls, query_db: AsyncSession, page_object: CategoryclassificationModel) -> CrudResponseModel:
        """
        新增垃圾分类信息service

        :param query_db: orm对象
        :param page_object: 新增垃圾分类对象
        :return: 新增垃圾分类校验结果
        """
        try:
            await CategoryclassificationDao.add_categoryClassification_dao(query_db, page_object)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def edit_categoryClassification_services(cls, query_db: AsyncSession, page_object: CategoryclassificationModel) -> CrudResponseModel:
        """
        编辑垃圾分类信息service

        :param query_db: orm对象
        :param page_object: 编辑垃圾分类对象
        :return: 编辑垃圾分类校验结果
        """
        edit_categoryClassification = page_object.model_dump(exclude_unset=True, exclude={'del_flag', 'create_by', 'create_time', })
        categoryClassification_info = await cls.categoryClassification_detail_services(query_db, page_object.record_id)
        if categoryClassification_info.record_id:
            try:
                await CategoryclassificationDao.edit_categoryClassification_dao(query_db, edit_categoryClassification)
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='更新成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='垃圾分类不存在')

    @classmethod
    async def delete_categoryClassification_services(cls, query_db: AsyncSession, page_object: DeleteCategoryclassificationModel) -> CrudResponseModel:
        """
        删除垃圾分类信息service

        :param query_db: orm对象
        :param page_object: 删除垃圾分类对象
        :return: 删除垃圾分类校验结果
        """
        if page_object.record_ids:
            record_id_list = page_object.record_ids.split(',')
            try:
                for record_id in record_id_list:
                    await CategoryclassificationDao.delete_categoryClassification_dao(query_db, CategoryclassificationModel(recordId=record_id))
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='删除成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='传入记录ID为空')

    @classmethod
    async def categoryClassification_detail_services(cls, query_db: AsyncSession, record_id: int) -> CategoryclassificationModel:
        """
        获取垃圾分类详细信息service

        :param query_db: orm对象
        :param record_id: 记录ID
        :return: 记录ID对应的信息
        """
        categoryClassification = await CategoryclassificationDao.get_categoryClassification_detail_by_id(query_db, record_id=record_id)
        result = CategoryclassificationModel(**CamelCaseUtil.transform_result(categoryClassification)) if categoryClassification else CategoryclassificationModel()

        return result

    @staticmethod
    async def export_categoryClassification_list_services(categoryClassification_list: list) -> bytes:
        """
        导出垃圾分类信息service

        :param categoryClassification_list: 垃圾分类信息列表
        :return: 垃圾分类信息对应excel的二进制数据
        """
        # 创建一个映射字典，将英文键映射到中文键
        mapping_dict = {
            'recordId': '记录ID',
            'categoryId': '垃圾类别ID',
            'imageUrl': '垃圾图片路径',
            'status': '处理状态',
            'uploadUserId': '上传用户ID',
            'uploadTime': '上传时间',
            'processUserId': '处理用户ID',
            'processTime': '处理时间',
            'delFlag': '删除标志',
            'createBy': '创建者',
            'createTime': '创建时间',
            'updateBy': '更新者',
            'updateTime': '更新时间',
            'remark': '备注',
        }
        binary_data = ExcelUtil.export_list2excel(categoryClassification_list, mapping_dict)

        return binary_data

    @classmethod
    async def predict_garbage_category_services(cls, image_bytes: bytes) -> dict:
        """
        预测垃圾类别service
        
        :param image_bytes: 图片二进制数据
        :return: 预测结果
        """
        classifier = GarbageClassifier()
        result = classifier.predict(image_bytes)
        return result
