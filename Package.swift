// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMaterialMonitorSDK",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "TPNMaterialMonitorSDK",
            targets: ["TPNMaterialMonitorSDKTarget"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "MaterialMonitorSDK",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/Material_monitor/nochina/1.0.4/MaterialMonitorSDK-1.0.4.zip",
            checksum: "0c2c3ab2be2dd189bcbafa46b8ceb4d048c772ebda4dd3533b235e97c21cff8b"
        ),
        .target(
            name: "TPNMaterialMonitorSDKTarget",
            dependencies: [
                "MaterialMonitorSDK"
            ],
            path: "Sources/TPNMaterialMonitorSDKTarget",
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreImage"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("StoreKit"),
                .linkedFramework("Network"),
                .linkedFramework("CoreTelephony"),
                .linkedLibrary("c++")
            ]
        )
    ]
)
