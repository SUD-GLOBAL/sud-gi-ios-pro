# SUDGI Pro iOS SDK

[English](README.md)

包版本：**3.2.0**。SDK 构建：**3.2.0.1502-pro**。要求 iOS 15.0 及以上、Swift tools 5.6 及以上。

支持 arm64 真机和 x86_64 模拟器。本次产物不含 arm64 模拟器切片。在 Apple Silicon 上构建模拟器版本时，将 `Any iOS Simulator SDK` 的 `Excluded Architectures` 设为 `arm64`，并使用支持 x86_64 的模拟器运行时。

## Swift Package Manager

1. 在 Xcode 中选择 **File > Add Package Dependencies…**，输入 `https://github.com/SUD-GLOBAL/sud-gi-ios-pro.git`。
2. 将依赖规则设为 **Exact Version**，输入 `3.2.0`。
3. 为 App target 选择所需的 Pro 产品。

使用本地克隆时，先运行 `git submodule update --init --recursive`。在 Xcode 中选择 **File > Add Package Dependencies… > Add Local…**，选中本目录。

- 选择 `SUDGI-pro` 集成 SDK，导入 `SUDGI`。
- 选择 `SUDOPWrappedClientKit-pro` 集成 OpenPaaS 包装层及 SDK，导入 `SUDOPWrappedClientKit`。

所有产品都通过 `sud-core-ios` 引入 `SUDCoreKit` 和 `SUDReport` 3.2.0。两套包装层的源码均通过 `Vendor/SUDGI` 子模块复用，并链接 Pro 版 SDK。

### SUDGIWrapper-pro

如需处理 App 与游戏之间的状态和回调，请按上方的本地集成步骤初始化子模块，然后选择 `SUDGIWrapper-pro`。已发布的 `3.2.0` 标签不包含此产品。

Pro 版复用标准版的 `SUDGIWrapper` 源码，采用 MIT 许可证，详见 `Vendor/SUDGI/Sources/SUDGIWrapper/LICENSE`。SDK 二进制及第三方依赖各自适用其原有许可条款。

该产品自动引入 Pro 版 SDK 和 `MJExtension`。Swift 中使用 `import SUDGIWrapper`，Objective-C 中使用 `@import SUDGIWrapper;`。从 Plus 示例迁移时，请移除示例中的本地 Wrapper 和标准版 SDK 依赖。

标准版和 Pro 版使用相同的模块名，每个 App target 选择一个版本。

## CocoaPods

```ruby
source 'https://github.com/SUD-GLOBAL/Specs.git'
source 'https://cdn.cocoapods.org/'
platform :ios, '15.0'
use_frameworks!

pod 'SUDGI-pro', '3.2.0'
```

执行 `pod install --repo-update`。SDK 导入名为 `SUDGI`，Pro Pod 已为模拟器排除 arm64，并自动解析公共依赖。

## QuickStart

API 使用与宿主回调可参考 [Hello-SUD-OpenPaaS-iOS](https://github.com/SudTechnology/Hello-SUD-OpenPaaS-iOS)。示例默认的 CocoaPods 包装层依赖标准版 `SUDGI` Pod；Pro 集成应选择链接 Pro SDK 的包装层配置，例如上述 `SUDOPWrappedClientKit-pro` SPM 产品。
