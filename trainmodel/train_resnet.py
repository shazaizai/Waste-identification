import torch
import torch.nn as nn
import torch.optim as optim
from torchvision import datasets, transforms, models
from torch.utils.data import DataLoader
import os
import time
import matplotlib.pyplot as plt
import numpy as np

# 设置设备
device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
print(f"使用设备: {device}")

# 数据集路径
traindata_dir = './dataset/train'
valdata_dir = './dataset/val'

# 数据预处理
data_transforms = {
    'train': transforms.Compose([
        transforms.RandomResizedCrop(224),
        transforms.RandomHorizontalFlip(),
        transforms.ToTensor(),
        transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225])
    ]),
    'val': transforms.Compose([
        transforms.Resize(256),
        transforms.CenterCrop(224),
        transforms.ToTensor(),
        transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225])
    ]),
}

# 加载数据集
train_dataset = datasets.ImageFolder(traindata_dir, transform=data_transforms['train'])
val_dataset = datasets.ImageFolder(valdata_dir, transform=data_transforms['val'])

# 划分训练集和验证集
# train_size = int(0.8 * len(dataset))
# val_size = len(dataset) - train_size
# train_dataset, val_dataset = torch.utils.data.random_split(dataset, [train_size, val_size])

# 创建数据加载器
train_loader = DataLoader(train_dataset, batch_size=32, shuffle=True, num_workers=4)
val_loader = DataLoader(val_dataset, batch_size=32, shuffle=False, num_workers=4)

print(f"训练集大小: {len(train_dataset)}")
print(f"验证集大小: {len(val_dataset)}")
print(f"类别: {train_dataset.classes}")

# 加载预训练的ResNet模型
model = models.resnet50(pretrained=True)

# 修改全连接层以适应我们的类别数量
num_ftrs = model.fc.in_features
model.fc = nn.Linear(num_ftrs, len(train_dataset.classes))
model = model.to(device)

# 定义损失函数和优化器
criterion = nn.CrossEntropyLoss()

optimizer = optim.Adam(model.parameters(), lr=0.001)

# 学习率调度器
scheduler = optim.lr_scheduler.StepLR(optimizer, step_size=7, gamma=0.1)

# 训练函数
def train_model(model, criterion, optimizer, scheduler, num_epochs=25, result_dir=None):
    since = time.time()
    
    best_model_wts = model.state_dict()
    best_acc = 0.0
    
    # 用于存储训练和验证的损失及精度
    train_losses = []
    val_losses = []
    train_accs = []
    val_accs = []
    
    # 设置matplotlib实时绘制
    plt.ion()
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(15, 5))
    fig.suptitle('Training Metrics')
    
    for epoch in range(num_epochs):
        print(f'Epoch {epoch}/{num_epochs - 1}')
        print('-' * 10)
        
        # 每个epoch都有训练和验证阶段
        for phase in ['train', 'val']:
            if phase == 'train':
                model.train()  # 设置模型为训练模式
                dataloader = train_loader
            else:
                model.eval()   # 设置模型为评估模式
                dataloader = val_loader
            
            running_loss = 0.0
            running_corrects = 0
            
            # 迭代数据
            for inputs, labels in dataloader:
                inputs = inputs.to(device)
                labels = labels.to(device)
                
                # 零参数梯度
                optimizer.zero_grad()
                
                # 前向
                # 只有在训练模式下才跟踪历史
                with torch.set_grad_enabled(phase == 'train'):
                    outputs = model(inputs)
                    _, preds = torch.max(outputs, 1)
                    loss = criterion(outputs, labels)
                    
                    # 反向传播 + 仅在训练阶段进行优化
                    if phase == 'train':
                        loss.backward()
                        optimizer.step()
                
                # 统计
                running_loss += loss.item() * inputs.size(0)
                running_corrects += torch.sum(preds == labels.data)
            
            if phase == 'train':
                scheduler.step()
            
            epoch_loss = running_loss / len(dataloader.dataset)
            epoch_acc = running_corrects.double() / len(dataloader.dataset)
            
            print(f'{phase} Loss: {epoch_loss:.4f} Acc: {epoch_acc:.4f}')
            
            # 存储指标
            if phase == 'train':
                train_losses.append(epoch_loss)
                train_accs.append(epoch_acc.item())
            else:
                val_losses.append(epoch_loss)
                val_accs.append(epoch_acc.item())
            
            # 深度复制模型
            if phase == 'val' and epoch_acc > best_acc:
                best_acc = epoch_acc
                best_model_wts = model.state_dict()
        
        # 绘制实时曲线图
        # 清除之前的绘图
        ax1.clear()
        ax2.clear()
        
        # 绘制损失曲线
        ax1.plot(range(epoch+1), train_losses, 'b-', label='Train Loss')
        ax1.plot(range(epoch+1), val_losses, 'r-', label='Val Loss')
        ax1.set_title('Loss vs Epochs')
        ax1.set_xlabel('Epochs')
        ax1.set_ylabel('Loss')
        ax1.legend()
        ax1.grid(True)
        
        # 绘制精度曲线
        ax2.plot(range(epoch+1), train_accs, 'b-', label='Train Acc')
        ax2.plot(range(epoch+1), val_accs, 'r-', label='Val Acc')
        ax2.set_title('Accuracy vs Epochs')
        ax2.set_xlabel('Epochs')
        ax2.set_ylabel('Accuracy')
        ax2.legend()
        ax2.grid(True)
        
        # 更新图形
        plt.tight_layout()
        plt.pause(0.1)
        
        print()
    
    time_elapsed = time.time() - since
    print(f'Training complete in {time_elapsed // 60:.0f}m {time_elapsed % 60:.0f}s')
    print(f'Best val Acc: {best_acc:4f}')
    
    # 保存训练曲线图
    if result_dir is not None:
        plt.savefig(f'{result_dir}/training_curves.png')
        print(f"训练曲线图已保存到 {result_dir}/training_curves.png")
    
    # 关闭交互模式，保持图形显示
    plt.ioff()
    plt.show()
    
    # 保存最佳模型权重
    model.load_state_dict(best_model_wts)
    return model, best_acc, time_elapsed

# 创建训练结果文件夹
train_time = time.strftime("%Y%m%d_%H%M%S", time.localtime())
result_dir = f'./training_results/training_results_{train_time}'
os.makedirs(result_dir, exist_ok=True)
print(f"训练结果将保存到: {result_dir}")

# 训练模型
best_model, best_acc, time_elapsed = train_model(model, criterion, optimizer, scheduler, num_epochs=25, result_dir=result_dir)

# 保存模型
model_save_path = f'{result_dir}/resnet50_garbage_classifier.pth'
torch.save(best_model.state_dict(), model_save_path)
print(f"模型已保存到 {model_save_path}")

# 保存完整模型（可选）
complete_model_save_path = f'{result_dir}/resnet50_garbage_classifier_complete.pth'
torch.save(best_model, complete_model_save_path)
print(f"完整模型已保存到 {complete_model_save_path}")

# 保存训练信息到文本文件
training_info_path = f'{result_dir}/training_info.txt'
with open(training_info_path, 'w') as f:
    f.write("训练参数和结果\n")
    f.write("=" * 50 + "\n")
    f.write(f"训练时间: {train_time}\n")
    f.write(f"训练设备: {device}\n")
    f.write(f"训练集大小: {len(train_dataset)}\n")
    f.write(f"验证集大小: {len(val_dataset)}\n")
    f.write(f"类别数量: {len(train_dataset.classes)}\n")
    f.write(f"类别列表: {train_dataset.classes}\n")
    f.write(f"训练轮次: {5}\n")
    f.write(f"学习率: {0.001}\n")
    f.write(f"批次大小: {32}\n")
    f.write(f"优化器: Adam\n")
    f.write(f"损失函数: CrossEntropyLoss\n")
    f.write(f"学习率调度器: StepLR(step_size=7, gamma=0.1)\n")
    f.write(f"\n最佳验证精度: {best_acc:.6f}\n")
    f.write(f"训练总时间: {time_elapsed // 60:.0f}m {time_elapsed % 60:.0f}s\n")

print(f"训练信息已保存到 {training_info_path}")
