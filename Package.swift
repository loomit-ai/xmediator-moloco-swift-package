// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorMoloco",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorMoloco", targets: ["XMediatorMolocoTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/moloco/moloco-sdk-ios-spm.git", exact: "4.13.0"),
        .package(url: "https://github.com/x3mads/xmediator-swift-package.git", .upToNextMajor(from: "1.163.0")),
    ],
    targets: [
        .target(
            name: "XMediatorMolocoTarget",
            dependencies: [
                .target(name: "XMediatorMoloco"),
                .product(name: "XMediator", package: "xmediator-swift-package"),
                .product(name: "MolocoSDK", package: "moloco-sdk-ios-spm"),
            ],
            path: "XMediatorMolocoTarget",
            linkerSettings: []
        ),
        .binaryTarget(
            name: "XMediatorMoloco",
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorMoloco/XMediatorMoloco-4.13.0.0.zip",
            checksum: "b7d79c342437c8b2d6bc8b655d16f3b769966891631dbc1fdd6d323e7727654a"
        ),
    ]
)
