// swift-tools-version: 5.6
import PackageDescription

let package = Package(
    name: "SUDGIPro",
    defaultLocalization: "en",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SUDGI-pro", targets: ["SUDGIIntegration"]),
        .library(
            name: "SUDGIWrapper-pro",
            targets: ["SUDGIWrapper", "SUDGIIntegration"]
        ),
        .library(
            name: "SUDOPWrappedClientKit-pro",
            targets: ["SUDOPWrappedClientKit", "SUDGIIntegration"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/SUD-GLOBAL/sud-core-ios.git", exact: "3.2.0"),
        .package(url: "https://github.com/CoderMJLee/MJExtension.git", .upToNextMinor(from: "3.4.1")),
        .package(url: "https://github.com/SDWebImage/SDWebImage.git", from: "5.12.2")
    ],
    targets: [
        .target(
            name: "SUDGIIntegration",
            dependencies: [
                "SUDGI",
                "libshine_wrapper",
                "shine",
                .product(name: "SUDCore", package: "sud-core-ios")
            ]
        ),
        .target(
            name: "SUDGIWrapper",
            dependencies: [
                "SUDGI",
                .product(name: "MJExtension", package: "MJExtension")
            ],
            path: "Vendor/SUDGI/Sources/SUDGIWrapper",
            exclude: ["LICENSE"],
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation")
            ]
        ),
        .target(
            name: "SUDOPWrappedClientKit",
            dependencies: [
                "SUDGI",
                .product(name: "MJExtension", package: "MJExtension"),
                .product(name: "SDWebImage", package: "SDWebImage"),
                "Masonry"
            ],
            path: "Vendor/SUDGI/Sources/SUDOPWrappedClientKit",
            exclude: ["LICENSE"],
            resources: [.process("Resource")],
            publicHeadersPath: ".",
            cSettings: [
                .headerSearchPath("Common"),
                .headerSearchPath("Common/Model"),
                .headerSearchPath("Comonents/ActionSheet"),
                .headerSearchPath("Comonents/Modal"),
                .headerSearchPath("Comonents/Preview"),
                .headerSearchPath("Comonents/Toast"),
                .headerSearchPath("Comonents/Video"),
                .headerSearchPath("Helper")
            ]
        ),
        .target(
            name: "Masonry",
            path: "Vendor/SUDGI/ThirdParty/Masonry",
            exclude: ["LICENSE"],
            sources: ["Masonry"],
            publicHeadersPath: "."
        ),
        .binaryTarget(name: "SUDGI", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDGI-pro/spm/SUDGI.xcframework.zip", checksum: "c71997ecb3921ffe7acdde170270b636f613fe6a8214efffda6a6d35aecd7ee3"),
        .binaryTarget(name: "libshine_wrapper", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDGI-pro/spm/libshine_wrapper.xcframework.zip", checksum: "dd54b12b51a25868937da931e4f9efe009e617e7bb3d4c0345a49b18389a96d9"),
        .binaryTarget(name: "shine", url: "https://nexus.sud.center/repository/ios/3.x/3.2.0/SUDGI-pro/spm/shine.xcframework.zip", checksum: "770f766812fc7bc39aa0a202aa4a6fd2cc751e1049512a7d4d63a6844eecf930")
    ]
)
