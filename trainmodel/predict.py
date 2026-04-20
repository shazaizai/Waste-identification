import torch
import torch.nn as nn
from torchvision import transforms, models
from PIL import Image
import os


class GarbageClassifier:
    def __init__(self, model_path, class_names, device=None):
        """
        初始化垃圾分类器
        
        参数:
            model_path: 模型文件路径 (.pth)
            class_names: 类别名称列表
            device: 设备，默认为自动选择 (cuda/cpu)
        """
        if device is None:
            self.device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
        else:
            self.device = device
        
        self.class_names = class_names
        
        # 加载模型
        self.model = models.resnet50(pretrained=False)
        num_ftrs = self.model.fc.in_features
        self.model.fc = nn.Linear(num_ftrs, len(class_names))
        self.model.load_state_dict(torch.load(model_path, map_location=self.device))
        self.model = self.model.to(self.device)
        self.model.eval()
        
        # 定义图片预处理
        self.transform = transforms.Compose([
            transforms.Resize(256),
            transforms.CenterCrop(224),
            transforms.ToTensor(),
            transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225])
        ])
    
    def predict(self, image_path):
        """
        对单张图片进行预测
        
        参数:
            image_path: 图片路径
        
        返回:
            dict: 包含预测结果的字典，包括预测类别、置信度和所有类别的概率
        """
        # 加载图片
        image = Image.open(image_path).convert('RGB')
        
        # 预处理
        input_tensor = self.transform(image).unsqueeze(0).to(self.device)
        
        # 预测
        with torch.no_grad():
            outputs = self.model(input_tensor)
            probabilities = torch.nn.functional.softmax(outputs, dim=1)
            _, preds = torch.max(outputs, 1)
        
        # 获取预测结果
        predicted_class = self.class_names[preds[0]]
        confidence = probabilities[0][preds[0]].item()
        
        # 所有类别的概率
        all_probabilities = {}
        for i, class_name in enumerate(self.class_names):
            all_probabilities[class_name] = probabilities[0][i].item()
        
        return {
            'predicted_class': predicted_class,
            'confidence': confidence,
            'all_probabilities': all_probabilities
        }


def main():
    # 示例使用
    # 类别名称列表（请与训练时一致）
    class_names = ['Btest', 'cans', 'glass', 'plastic']
    
    # 模型路径
    model_path = './training_results/training_results_20260123_162517/resnet50_garbage_classifier.pth'
    
    # 创建分类器
    classifier = GarbageClassifier(model_path, class_names)
    
    # 测试预测 - 测试不同类别的图片
    test_images = [
        './dataset/val/plastic/Monitoring_photo_test_25-Mar_11-25-10_01.jpg',
        './dataset/val/glass/prepared_data_all_MGS-05-Nov_02-47-40_01.jpg',
        './dataset/val/cans/Monitoring_photo_test_25-Mar_12-14-35_01.jpg'
    ]
    
    for test_image_path in test_images:
        if os.path.exists(test_image_path):
            print(f"\n{'='*50}")
            print(f"测试图片: {test_image_path}")
            result = classifier.predict(test_image_path)
            print(f"预测结果:")
            print(f"预测类别: {result['predicted_class']}")
            print(f"置信度: {result['confidence']:.4f}")
            print("\n所有类别的概率:")
            for class_name, prob in result['all_probabilities'].items():
                print(f"  {class_name}: {prob:.4f}")
        else:
            print(f"测试图片不存在: {test_image_path}")


if __name__ == "__main__":
    main()
