// swift-tools-version: 5.6
import PackageDescription

let package = Package(
    name: "SUDGIPro",
    defaultLocalization: "en",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SUDGI-pro", targets: ["SUDGIIntegration"]),
        .library(
            name: "SUDOPWrappedClientKit-pro",
            targets: ["SUDOPWrappedClientKit", "SUDGIIntegration"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/SUD-GLOBAL/sud-core-ios.git", exact: "3.1.0"),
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
        .binaryTarget(
            name: "SUDGI",
            path: "Frameworks/SUDGI.xcframework.zip"
        ),
        .binaryTarget(
            name: "libshine_wrapper",
            path: "Frameworks/libshine_wrapper.xcframework"
        ),
        .binaryTarget(name: "shine", path: "Frameworks/shine.xcframework")
    ]
)
