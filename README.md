# Aether-APP

Aether 的 Flutter 基础框架，面向 iOS 和 Android。

## 环境

- Flutter 3.50.3 stable
- Dart 3.14.3

## 运行

```bash
flutter pub get
flutter run
```

## 目录

```text
lib/
  main.dart                 应用入口
  app.dart                  MaterialApp、主题和路由装配
  core/
    router/                 go_router 路由
    settings/               主题模式等应用设置
    theme/                  浅色 / 深色主题
  features/
    home/                   首页
    settings/               设置页
  shared/                   后续共用组件
```

新增页面时，在 `lib/features/` 下建立模块，并在 `lib/core/router/app_router.dart` 注册路由。

## 检查

```bash
flutter analyze
flutter test
```
