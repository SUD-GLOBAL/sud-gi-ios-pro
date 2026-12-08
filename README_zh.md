# SUDGI Pro iOS SDK

[English](README.md)

包版本：**3.1.0**。SDK 构建：**3.1.0.1501-pro**。要求 iOS 15.0 及以上、Swift tools 5.6 及以上。

支持 arm64 真机和 x86_64 模拟器。本次产物不含 arm64 模拟器切片。在 Apple Silicon 上构建模拟器版本时，将 `Any iOS Simulator SDK` 的 `Excluded Architectures` 设为 `arm64`，并使用支持 x86_64 的模拟器运行时。

## Swift Package Manager

1. 在 Xcode 中选择 **File > Add Package Dependencies…**，输入 `https://github.com/SUD-GLOBAL/sud-gi-ios-pro.git`。
2. 将依赖规则设为 **Exact Version**，输入 `3.1.0`。
3. 为 App target 选择所需的 Pro 产品。

使用本地克隆时，先运行 `git submodule update --init --recursive`。在 Xcode 中选择 **File > Add Package Dependencies… > Add Local…**，选中本目录。

- 选择 `SUDGI-pro` 集成 SDK。
- 选择 `SUDOPWrappedClientKit-pro` 集成包装层及 SDK。

两个产品自动引入 `sud-core-ios` 的 `3.1.0`，共用 `SUDCoreKit` 和 `SUDReport`。包装层及 Masonry 通过 submodule 固定复用标准版 `sud-gi-ios` 的 `3.1.0` 源码，并链接 Pro 二进制。

导入的模块名仍为 `SUDGI` 和 `SUDOPWrappedClientKit`：

```swift
import SUDGI
// 使用包装层产品时：
import SUDOPWrappedClientKit
```

标准版和 Pro 版使用相同的模块名，每个 App target 选择一个版本。

## CocoaPods

```ruby
source 'https://github.com/SUD-GLOBAL/Specs.git'
source 'https://cdn.cocoapods.org/'
platform :ios, '15.0'
use_frameworks!

pod 'SUDGI-pro', '3.1.0'
```

Pro 规格发布后执行 `pod install --repo-update`。SDK 导入名为 `SUDGI`，Pro Pod 已为模拟器排除 arm64，并自动解析公共依赖。

## QuickStart

API 使用与宿主回调可参考 [Hello-SUD-OpenPaaS-iOS](https://github.com/SudTechnology/Hello-SUD-OpenPaaS-iOS)。示例默认的 CocoaPods 包装层依赖标准版 `SUDGI` Pod；Pro 集成应选择链接 Pro SDK 的包装层配置，例如上述 `SUDOPWrappedClientKit-pro` SPM 产品。
