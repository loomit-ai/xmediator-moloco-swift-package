// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorMoloco",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorMoloco", targets: ["XMediatorMolocoTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/moloco/moloco-sdk-ios-spm.git", exact: "4.12.0"),
        .package(url: "https://github.com/x3mads/xmediator-swift-package.git", .upToNextMajor(from: "1.145.0")),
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
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorMoloco/XMediatorMoloco-4.12.0.0.zip",
            checksum: "fc35aff24c5ea8d126bcb0e7b22bb1491c20dd85f38cd38bb0dd5efecbb4976b"
        ),
    ]
)
