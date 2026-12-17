# SUDGI Pro iOS SDK

[简体中文](README_zh.md)

Package version: **3.2.0**. SDK build: **3.2.0.1502-pro**. Requires iOS 15.0+ and Swift tools 5.6+.

The SDK supports arm64 devices and x86_64 simulators. This build has no arm64 simulator slice. For simulator builds on Apple Silicon, set `Excluded Architectures` to `arm64` for `Any iOS Simulator SDK` and use an x86_64-capable simulator runtime.

## Swift Package Manager

1. In Xcode, choose **File > Add Package Dependencies…** and enter `https://github.com/SUD-GLOBAL/sud-gi-ios-pro.git`.
2. Select **Exact Version** and enter `3.2.0`.
3. Select the Pro product required by your app target.

For a local checkout, initialize its submodules with `git submodule update --init --recursive`. In Xcode, choose **File > Add Package Dependencies… > Add Local…** and select this directory.

- Select `SUDGI-pro` for the SDK and use `import SUDGI`.
- Select `SUDOPWrappedClientKit-pro` for the OpenPaaS wrapper and SDK and use `import SUDOPWrappedClientKit`.

All products include `SUDCoreKit` and `SUDReport` 3.2.0 through `sud-core-ios`. Both wrappers use sources from the pinned `Vendor/SUDGI` submodule and link against the Pro SDK.

### SUDGIWrapper-pro

For game state models and callbacks between the app and the game, follow the local checkout steps above to initialize the submodule, then select `SUDGIWrapper-pro`. The published `3.2.0` tag does not include this product.

Pro uses the same MIT-licensed `SUDGIWrapper` source code as the standard edition. See `Vendor/SUDGI/Sources/SUDGIWrapper/LICENSE`. The SDK binaries and third-party dependencies retain their own license terms.

The product includes the Pro SDK and `MJExtension`. Use `import SUDGIWrapper` in Swift or `@import SUDGIWrapper;` in Objective-C. When migrating from the Plus sample, remove its local wrapper and standard SDK dependencies.

Standard and Pro SDKs use the same module names. Choose one edition per app target.

## CocoaPods

```ruby
source 'https://github.com/SUD-GLOBAL/Specs.git'
source 'https://cdn.cocoapods.org/'
platform :ios, '15.0'
use_frameworks!

pod 'SUDGI-pro', '3.2.0'
```

Run `pod install --repo-update`. The SDK imports as `SUDGI`. The Pro pod excludes arm64 for simulator builds and resolves its shared dependencies automatically.

## QuickStart

See [Hello-SUD-OpenPaaS-iOS](https://github.com/SudTechnology/Hello-SUD-OpenPaaS-iOS) for API usage and host callbacks. Its default CocoaPods wrapper depends on the standard `SUDGI` pod; a Pro integration must select a wrapper configuration that links the Pro SDK, such as the `SUDOPWrappedClientKit-pro` SPM product above.
