// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "Wrapper",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "Wrapper",
            targets: ["Wrapper"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/DataDog/dd-sdk-ios.git", branch: "develop"),
        .package(url: "https://github.com/kstenerud/KSCrash.git", from: "2.5.0"),
        .package(url: "https://github.com/open-telemetry/opentelemetry-swift-core", .upToNextMinor(from: "2.3.0"))
    ],
    targets: [
        .target(
            name: "Wrapper",
            dependencies: [
                .product(name: "DatadogCore", package: "dd-sdk-ios"),
                .product(name: "DatadogLogs", package: "dd-sdk-ios"),
                .product(name: "DatadogTrace", package: "dd-sdk-ios"),
                .product(name: "DatadogRUM", package: "dd-sdk-ios"),
                .product(name: "DatadogSessionReplay", package: "dd-sdk-ios"),
                .product(name: "DatadogCrashReporting", package: "dd-sdk-ios"),
                .product(name: "DatadogWebViewTracking", package: "dd-sdk-ios"),
                .product(name: "DatadogFlags", package: "dd-sdk-ios"),
                .product(name: "DatadogProfiling", package: "dd-sdk-ios"),
                .product(name: "OpenTelemetryApi", package: "opentelemetry-swift-core"),
                .product(name: "Recording", package: "KSCrash"),
                .product(name: "Filters", package: "KSCrash")
            ]
        )
    ]
)
