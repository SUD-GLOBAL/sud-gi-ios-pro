# SUDGI Pro iOS SDK

[简体中文](README_zh.md)

Package version: **3.1.0**. SDK build: **3.1.0.1501-pro**. Requires iOS 15.0+ and Swift tools 5.6+.

The SDK supports arm64 devices and x86_64 simulators. This build has no arm64 simulator slice. For simulator builds on Apple Silicon, set `Excluded Architectures` to `arm64` for `Any iOS Simulator SDK` and use an x86_64-capable simulator runtime.

## Swift Package Manager

1. In Xcode, choose **File > Add Package Dependencies…** and enter `https://github.com/SUD-GLOBAL/sud-gi-ios-pro.git`.
2. Select **Exact Version** and enter `3.1.0`.
3. Select the Pro product required by your app target.

For a local checkout, initialize its submodules with `git submodule update --init --recursive`. In Xcode, choose **File > Add Package Dependencies… > Add Local…** and select this directory.

- Select `SUDGI-pro` for the SDK.
- Select `SUDOPWrappedClientKit-pro` to include the wrapper and SDK.

The products bring in `SUDCoreKit` and `SUDReport` from `sud-core-ios` version `3.1.0`. The wrapper source and Masonry are pinned to the standard `sud-gi-ios` tag `3.1.0` through a submodule and compile against the Pro binary.

The import names remain `SUDGI` and `SUDOPWrappedClientKit`:

```swift
import SUDGI
// When using the wrapper product:
import SUDOPWrappedClientKit
```

Standard and Pro SDKs use the same module names. Choose one edition per app target.

## CocoaPods

```ruby
source 'https://github.com/SUD-GLOBAL/Specs.git'
source 'https://cdn.cocoapods.org/'
platform :ios, '15.0'
use_frameworks!

pod 'SUDGI-pro', '3.1.0'
```

Run `pod install --repo-update` after the Pro specification has been published. The SDK imports as `SUDGI`. The Pro pod excludes arm64 for simulator builds and resolves its shared dependencies automatically.

## QuickStart

See [Hello-SUD-OpenPaaS-iOS](https://github.com/SudTechnology/Hello-SUD-OpenPaaS-iOS) for API usage and host callbacks. Its default CocoaPods wrapper depends on the standard `SUDGI` pod; a Pro integration must select a wrapper configuration that links the Pro SDK, such as the `SUDOPWrappedClientKit-pro` SPM product above.
