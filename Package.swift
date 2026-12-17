// swift-tools-version: 6.0
import PackageDescription

// React Native links this package into the app at
// build/generated/autolinking/libs/IosGlurView, and the paths below start there.
let reactPackages: [Package.Dependency] = [
    .package(name: "ReactNative", path: "../../../../xcframeworks"),
    .package(name: "React-GeneratedCode", path: "../../../ios"),
]

let reactHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
    .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
]

let reactCxxSettings: [CXXSetting] = [
    .define("FOLLY_CFG_NO_COROUTINES", to: "1"),
    .define("FOLLY_HAVE_CLOCK_GETTIME", to: "1"),
    .define("RCT_NEW_ARCH_ENABLED", to: "1"),
    .define("DEBUG", .when(configuration: .debug)),
    .define("NDEBUG", .when(configuration: .release)),
]

// SwiftPM does not compile Swift and Objective-C++ in one target.
let package = Package(
    name: "IosGlurView",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "IosGlurView", targets: ["IosGlurView", "IosGlurViewObjC"]),
    ],
    dependencies: reactPackages,
    targets: [
        .target(
            name: "IosGlurView",
            path: ".",
            sources: [
                "ios/Glur/Sources/Glur/BlurDirection.swift",
                "ios/Glur/Sources/Glur/CompatibilityModifier.swift",
                "ios/Glur/Sources/Glur/Glur.swift",
                "ios/Glur/Sources/Glur/GlurModifier.swift",
                "ios/GlurHostingView.swift",
            ],
            resources: [
                .process("ios/Glur/Sources/Glur/Resources/blur.metal"),
                .process("ios/Glur/Sources/Glur/Resources/noise.metal"),
            ]
        ),
        .target(
            name: "IosGlurViewObjC",
            dependencies: ["IosGlurView"] + reactHeaders,
            path: ".",
            exclude: ["ios/Glur"],
            sources: ["ios/IosGlurView.mm"],
            publicHeadersPath: "ios",
            cxxSettings: reactCxxSettings
        ),
    ],
    swiftLanguageModes: [.v5],
    cxxLanguageStandard: .cxx20
)
