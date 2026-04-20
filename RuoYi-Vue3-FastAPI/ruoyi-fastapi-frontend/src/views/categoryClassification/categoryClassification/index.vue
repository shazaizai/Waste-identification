<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <!-- <el-form-item label="垃圾类别ID" prop="categoryId">
        <el-input
          v-model="queryParams.categoryId"
          placeholder="请选择垃圾类别"
          clearable
          style="width: 240px"
          @keyup.enter="handleQuery"
        />
      </el-form-item> -->
      <el-form-item label="垃圾类别" prop="categoryId">
        <el-select v-model="queryParams.categoryId" placeholder="请选择垃圾类别" clearable style="width: 240px">
          <el-option label="全部类别" value="" />
          <el-option label="废金属" value="1" />
          <el-option label="废玻璃" value="2" />
          <el-option label="废塑料" value="3" />
          <el-option label="砖石废料" value="4" />
        </el-select>
      </el-form-item>

      <el-form-item label="处理状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择处理状态" clearable style="width: 240px">
          <el-option label="全部状态" value="" />
          <el-option label="已处理" value="1" />
          <el-option label="未处理" value="0" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['categoryClassification:categoryClassification:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleProcess"
          v-hasPermi="['categoryClassification:categoryClassification:edit']"
        >处理垃圾</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['categoryClassification:categoryClassification:remove']"
        >删除</el-button>
      </el-col>
      <!-- <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['categoryClassification:categoryClassification:export']"
        >导出</el-button>
      </el-col> -->
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="categoryClassificationList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <!-- <el-table-column label="记录ID" align="center" prop="recordId" /> -->
      <el-table-column type="index" label="序号" align="center" width="80" />
      <el-table-column label="垃圾类别" align="center" prop="categoryId">
        <template #default="scope">
          <span>{{ getCategoryName(scope.row.categoryId) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="垃圾图片" align="center" prop="imageUrl" width="120">
        <template #default="scope">
          <el-image
            v-if="scope.row.imageUrl"
            :src="getImageUrl(scope.row.imageUrl)"
            fit="cover"
            :preview-src-list="[getImageUrl(scope.row.imageUrl)]"
            class="table-image"
          />
          <span v-else>-</span>
        </template>
      </el-table-column>
      <el-table-column label="处理状态" align="center" prop="status">
        <template #default="scope">
          <span>{{ scope.row.status === '1' ? '已处理' : '未处理' }}</span>
        </template>
      </el-table-column>
      <!-- <el-table-column label="上传用户ID" align="center" prop="uploadUserId" />  -->
      <el-table-column label="上传时间" align="center" prop="uploadTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.uploadTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <!-- <el-table-column label="处理用户ID" align="center" prop="processUserId" /> -->
      <el-table-column label="操作时间" align="center" prop="processTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.processTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="处理方法" align="center" prop="remark" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template #default="scope">
          <el-button link type="primary" icon="Edit" @click="handleProcess(scope.row)" v-hasPermi="['categoryClassification:categoryClassification:edit']">处理垃圾</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-hasPermi="['categoryClassification:categoryClassification:remove']">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      v-model:page="queryParams.pageNum"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />
    <!-- 处理垃圾对话框 -->
    <el-dialog :title="title" v-model="open" width="500px" append-to-body>
      <el-form ref="categoryClassificationRef" :model="form" :rules="rules" label-width="80px">
      <el-form-item label="垃圾类别" prop="categoryId">
        <div v-if="form.categoryId !== null && form.categoryId !== undefined" style="width: 240px; padding: 10px; border: 1px solid #DCDFE6; border-radius: 4px; background-color: #F5F7FA; color: #606266;">
          {{ getCategoryName(form.categoryId) }}
        </div>
        <el-select v-else v-model="form.categoryId" placeholder="请选择垃圾类别" disabled style="width: 240px">
          <el-option 
            v-for="category in categoryList" 
            :key="category.categoryId" 
            :label="category.categoryName" 
            :value="category.categoryId" 
          />
        </el-select>
      </el-form-item>
      <el-form-item label="处理状态" prop="status">
        <el-select v-model="form.status" placeholder="请选择处理状态" style="width: 240px">
          <el-option label="已处理" value="1" />
          <el-option label="未处理" value="0" />
        </el-select>
      </el-form-item>
      <!-- <el-form-item label="处理用户ID" prop="processUserId">
        <el-input v-model="form.processUserId" placeholder="请输入处理用户ID" />
      </el-form-item> -->
      <el-form-item label="操作时间" prop="processTime">
        <el-date-picker
          v-model="form.processTime"
          type="datetime"
          placeholder="选择操作时间"
          style="width: 240px"
        />
      </el-form-item>
      <el-form-item label="处理方法" prop="remark">
        <el-input v-model="form.remark" placeholder="请输入处理方法" type="textarea" />
      </el-form-item>

      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>
    <!-- 添加垃圾分类对话框 - 智能分类界面 -->
    <el-dialog :title="title" v-model="open1" width="700px" append-to-body>
      <div class="classification-container">
        <p class="mb-4 text-gray-600">上传垃圾图片，系统将自动进行分类识别</p>
        
        <!-- 图片上传区域 -->
        <el-upload
          class="image-uploader"
          drag
          :auto-upload="false"
          :show-file-list="false"
          :on-change="handleImageUpload"
          accept="image/*"
          ref="uploadRef"
        >
          <el-icon class="el-icon--upload"><upload-filled /></el-icon>
          <div class="el-upload__text">
            将文件拖到此处，或<em>点击上传</em>
          </div>
          <template #tip>
            <div class="el-upload__tip">
              支持 PNG, JPG, GIF 格式，最大 5MB
            </div>
          </template>
        </el-upload>
        
        <!-- 图片预览 -->
        <div v-if="imagePreview" class="mt-4">
          <h4 class="text-lg font-medium mb-2">图片预览</h4>
          <div class="flex justify-center">
            <img :src="imagePreview" class="max-h-64 rounded-lg shadow-sm" width="200" height="200" alt="预览图" />
          </div>
          <div class="mt-4 text-center">
            <el-button 
              type="primary" 
              :loading="predicting"
              @click="handleClassify"
              :disabled="!imagePreview"
            >
              {{ predicting ? '分类中...' : '开始分类' }}
            </el-button>
          </div>
        </div>
        
        <!-- 分类结果 -->
        <div v-if="classificationResult" class="mt-6">
          <h4 class="text-lg font-medium mb-2">分类结果</h4>
          <el-card class="result-card">
            <div class="flex items-center mb-4">
              <div class="flex-shrink-0 bg-green-100 rounded-full p-2">
                <el-icon class="h-6 w-6 text-green-600"><circle-check /></el-icon>
              </div>
              <div class="ml-4">
                <p class="text-sm text-gray-500">识别类别</p>
                <p class="text-lg font-medium text-gray-900">{{ getCategoryName(categoryMap[classificationResult.predicted_class]) }}</p>
              </div>
            </div>
            <div>
              <p class="text-sm text-gray-500">可信度</p>
              <el-progress 
                :percentage="Math.round(classificationResult.confidence * 100)" 
                :color="getProgressColor(classificationResult.confidence)"
              />
              <p class="text-sm font-medium text-gray-700 mt-1">
                {{ (classificationResult.confidence * 100).toFixed(2) }}%
              </p>
            </div>
            <div class="mt-4 text-center">
              <el-button type="success" @click="handleSaveResult">保存结果</el-button>
            </div>
          </el-card>
        </div>
      </div>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="cancelAdd">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="Categoryclassification">
import { listCategoryclassification, getCategoryclassification, delCategoryclassification, addCategoryclassification, updateCategoryclassification, predictGarbageCategory } from "@/api/categoryClassification/categoryClassification";
import { listCategoryclass } from "@/api/category/CategoryClass";
import { uploadFile } from "@/api/common";
import { UploadFilled, CircleCheck } from '@element-plus/icons-vue'

const { proxy } = getCurrentInstance();

const categoryClassificationList = ref([]);
const open = ref(false);
const open1 = ref(false);
const loading = ref(true);
const showSearch = ref(true);
const ids = ref([]);
const single = ref(true);
const multiple = ref(true);
const total = ref(0);
const title = ref("");

const uploadRef = ref(null);
const imagePreview = ref(null);
const selectedFile = ref(null);
const predicting = ref(false);
const classificationResult = ref(null);

// 类别列表
const categoryList = ref([]);

const categoryMap = {
  'Btest': 4,
  'cans': 1,
  'glass': 2,
  'plastic': 3
};

// 反向映射，ID到类别名称
const idToCategoryMap = {
  4: '砖石废料',
  1: '废金属',
  2: '废玻璃',
  3: '废塑料'
};

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    categoryId: null,
    imageUrl: null,
    status: null,
    uploadUserId: null,
    uploadTime: null,
    processUserId: null,
    processTime: null,
  },
  rules: {
    categoryId: [
      { required: true, message: "垃圾类别ID不能为空", trigger: "blur" }
    ],
    status: [
      { required: true, message: "处理状态不能为空", trigger: "change" }
    ],
    processUserId: [
      { required: true, message: "处理用户ID不能为空", trigger: "blur" }
    ],
    processTime: [
      { required: true, message: "处理时间不能为空", trigger: "change" }
    ],
    remark: [
      { required: true, message: "处理方法不能为空", trigger: "blur" }
    ],
    // uploadUserId: [
    //   { required: true, message: "上传用户ID不能为空", trigger: "blur" }
    // ],
    uploadTime: [
      { required: true, message: "上传时间不能为空", trigger: "blur" }
    ],
  }
});

const { queryParams, form, rules } = toRefs(data);

/** 查询垃圾分类列表 */
function getList() {
  loading.value = true;
  // 确保 categoryId 是整数类型
  const params = { ...queryParams.value };
  if (params.categoryId !== null && params.categoryId !== undefined && params.categoryId !== '') {
    params.categoryId = parseInt(params.categoryId);
  }
  listCategoryclassification(params).then(response => {
    categoryClassificationList.value = response.rows;
    total.value = response.total;
    loading.value = false;
  });
}

/** 取消按钮 */
function cancel() {
  open.value = false;
  reset();
}

/** 取消新增 */
function cancelAdd() {
  open1.value = false;
  resetAddForm();
}

/** 重置新增表单 */
function resetAddForm() {
  imagePreview.value = null;
  selectedFile.value = null;
  classificationResult.value = null;
  predicting.value = false;
  if (uploadRef.value) {
    uploadRef.value.clearFiles();
  }
  reset();
}

/** 表单重置 */
function reset() {
  form.value = {
    recordId: null,
    categoryId: null,
    imageUrl: null,
    status: null,
    uploadUserId: null,
    uploadTime: null,
    processUserId: null,
    processTime: null,
    delFlag: null,
    createBy: null,
    createTime: null,
    updateBy: null,
    updateTime: null,
    remark: null,
  };
  proxy.resetForm("categoryClassificationRef");
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1;
  getList();
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef");
  handleQuery();
}

/** 多选框选中数据  */
function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.recordId);
  single.value = selection.length != 1;
  multiple.value = !selection.length;
}

/** 新增按钮操作 */
function handleAdd() {
  resetAddForm();
  open1.value = true;
  title.value = "添加垃圾分类";
}

/** 处理垃圾按钮操作 */
function handleProcess(row) {
  reset();
  const _recordId = row.recordId || ids.value;
  getCategoryclassification(_recordId).then(response => {
    form.value = response.data;
    // 设置默认处理状态为已处理
    if (!form.value.status) {
      form.value.status = '1';
    }
    // 设置默认处理用户ID为1（暂时固定）
    if (!form.value.processUserId) {
      form.value.processUserId = 1;
    }
    // 设置默认处理时间为当前时间
    if (!form.value.processTime) {
      form.value.processTime = new Date();
    }
    // 根据垃圾类别设置默认处理方法
    if (!form.value.remark) {
      const categoryId = form.value.categoryId;
      switch (categoryId) {
        case 1:
        case '1':
          form.value.remark = '建议采用回收熔炼的方式，通过分选、破碎后重新进入冶炼环节，实现资源的循环利用。';
          break;
        case 2:
        case '2':
          form.value.remark = '建议进行分类清洗后破碎重熔，制成新的玻璃制品，或者将其粉碎作为建筑材料（如玻璃沥青）使用。';
          break;
        case 3:
        case '3':
          form.value.remark = '建议根据材质分类回收后再生造粒，用于制造新的塑料制品，或者通过化学分解（如热解）转化为燃料油。';
          break;
        case 4:
        case '4':
          form.value.remark = '建议进行破碎筛分，作为再生骨料用于道路基层、生产再生砖或混凝土砌块。';
          break;
        default:
          form.value.remark = '';
      }
    }
    open.value = true;
    title.value = "处理垃圾";
  });
}

/** 提交按钮 */
function submitForm() {
  proxy.$refs["categoryClassificationRef"].validate(valid => {
    if (valid) {
      if (form.value.recordId != null) {
        updateCategoryclassification(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功");
          open.value = false;
          getList();
        });
      } else {
        addCategoryclassification(form.value).then(response => {
          proxy.$modal.msgSuccess("新增成功");
          open1.value = false;
          getList();
        });
      }
    }
  });
}

/** 删除按钮操作 */
function handleDelete(row) {
  const _recordIds = row.recordId || ids.value;
  proxy.$modal.confirm('是否确认删除？').then(function() {
    return delCategoryclassification(_recordIds);
  }).then(() => {
    getList();
    proxy.$modal.msgSuccess("删除成功");
  }).catch(() => {});
}


/** 导出按钮操作 */
function handleExport() {
  proxy.download('categoryClassification/categoryClassification/export', {
    ...queryParams.value
  }, `categoryClassification_${new Date().getTime()}.xlsx`);
}

/** 是否渲染字段 */
function renderField(insert, edit) {
  return form.value.recordId == null ? insert : edit;
}

/** 处理图片上传 */
function handleImageUpload(file) {
  if (file.size > 5 * 1024 * 1024) {
    proxy.$modal.msgError("图片大小不能超过5MB");
    return;
  }
  
  selectedFile.value = file.raw;
  
  const reader = new FileReader();
  reader.onload = (e) => {
    imagePreview.value = e.target.result;
    classificationResult.value = null;
  };
  reader.readAsDataURL(file.raw);
}

/** 处理分类 */
async function handleClassify() {
  if (!selectedFile.value) {
    proxy.$modal.msgError("请先上传图片");
    return;
  }
  
  predicting.value = true;
  try {
    const response = await predictGarbageCategory(selectedFile.value);
    classificationResult.value = response.data;
    proxy.$modal.msgSuccess("分类成功");
  } catch (error) {
    proxy.$modal.msgError("分类失败: " + (error.message || "未知错误"));
  } finally {
    predicting.value = false;
  }
}

/** 保存分类结果 */
async function handleSaveResult() {
  if (!classificationResult.value) {
    proxy.$modal.msgError("请先进行分类");
    return;
  }
  
  if (!selectedFile.value) {
    proxy.$modal.msgError("请先上传图片");
    return;
  }
  
  try {
    // 上传图片到服务器
    const uploadResponse = await uploadFile(selectedFile.value);
    const imageUrl = uploadResponse.fileName;
    
    // 设置表单数据
    form.value.categoryId = categoryMap[classificationResult.value.predicted_class] || 0;
    form.value.imageUrl = imageUrl;
    form.value.status = '0'; // 处理状态为0
    form.value.uploadUserId = 1; // 上传用户ID，暂时固定为1
    form.value.uploadTime = new Date();
    form.value.createTime = new Date();
    
    // 保存到数据库
    await addCategoryclassification(form.value);
    
    proxy.$modal.msgSuccess("保存成功");
    open1.value = false;
    resetAddForm();
    getList();
  } catch (error) {
    proxy.$modal.msgError("保存失败: " + (error.message || "未知错误"));
  }
}

/** 获取垃圾类别列表 */
function getCategoryList() {
  listCategoryclass({ pageNum: 1, pageSize: 100 }).then(response => {
    if (response.code === 200 && response.rows) {
      categoryList.value = response.rows;
    }
  });
}

/** 获取进度条颜色 */
function getProgressColor(confidence) {
  if (confidence >= 0.8) return '#67C23A';
  if (confidence >= 0.6) return '#E6A23C';
  return '#F56C6C';
}

/** 获取完整的图片URL */
function getImageUrl(imagePath) {
  // 如果已经是完整的URL，直接返回
  if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
    return imagePath;
  }
  // 否则，构建完整的URL
  return import.meta.env.VITE_APP_BASE_API + imagePath;
}

/** 根据类别ID获取类别名称 */
function getCategoryName(categoryId) {
  // 确保 categoryId 是字符串类型，与 idToCategoryMap 的键类型一致
  const id = String(categoryId);
  // 从categoryList中查找类别名称
  const category = categoryList.value.find(item => String(item.categoryId) === id);
  if (category) {
    return category.categoryName;
  }
  // 如果找不到，使用默认映射
  return idToCategoryMap[id] || '未知';
}

getList();
getCategoryList();
</script>

<style scoped>
.classification-container {
  padding: 10px 0;
}

.image-uploader {
  width: 100%;
}

.result-card {
  background-color: #f5f7fa;
}

.table-image {
  width: 80px;
  height: 80px;
  border-radius: 4px;
  cursor: pointer;
  vertical-align: middle;
}

/* 确保图片预览层级高于其他元素 */
:deep(.el-image-viewer) {
  z-index: 9999 !important;
}
</style>