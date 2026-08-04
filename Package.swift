// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "WorkbookPackage",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
        .watchOS(.v10),
        .visionOS(.v1),
    ],
    products: [
        // Automatic linking lets Xcode choose static vs dynamic per client target.
        .library(
            name: "WorkbookPackage",
            targets: ["WorkbookPackage"]
        ),
    ],
    targets: [
        .target(
            name: "WorkbookPackage",
            swiftSettings: [
                .swiftLanguageMode(.v6),
            ]
        ),
        .testTarget(
            name: "WorkbookPackageTests",
            dependencies: ["WorkbookPackage"],
            swiftSettings: [
                .swiftLanguageMode(.v6),
            ]
        ),
    ]
)
