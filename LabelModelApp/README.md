# 水墨中国 - iOS应用

一个水墨风格的中国城市知识问答iOS应用。

## 功能特点

- 🎨 水墨风格的中国地图界面
- 🏙️ 8个著名城市：北京、上海、杭州、西安、成都、广州、南京、苏州
- ✨ 城市闪烁光晕效果
- 🎯 10道闯关问答题
- 📱 精美的UI设计

## 项目结构

```
LabelModelApp/
├── LabelModelApp/
│   ├── LabelModelApp.swift          # 应用入口
│   ├── Models.swift                  # 数据模型
│   ├── QuestionData.swift            # 题目数据
│   ├── MapView.swift                 # 地图界面
│   ├── QuizView.swift                # 问答界面
│   └── Assets.xcassets/              # 资源文件
└── LabelModelApp.xcodeproj/          # Xcode项目
```

## 如何运行

1. 使用Xcode打开 `LabelModelApp.xcodeproj`
2. 选择模拟器或真机设备
3. 点击运行按钮或按 Cmd+R

## 添加新题目

在 `QuestionData.swift` 文件中，你可以：

1. 为现有城市添加新题目
2. 添加新城市和题目

### 添加题目示例

```swift
let beijingQuestions: [Question] = [
    // 现有题目...
    Question(
        title: "新题目",
        imageName: "beijing3",
        description: "题目描述",
        options: [
            Option(text: "正确答案", isCorrect: true),
            Option(text: "错误答案", isCorrect: false)
        ]
    )
]
```

## 技术栈

- SwiftUI
- iOS 17.0+
- Xcode 15.0+

## 后续扩展

- 添加更多城市
- 增加题目数量
- 添加成就系统
- 添加音效
- 支持深色模式
