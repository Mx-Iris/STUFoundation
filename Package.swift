// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "STUFoundation",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15),
        .macCatalyst(.v13),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "STUFoundation", targets: ["STUFoundation"]),
    ],
    targets: [
        .target(
            name: "STUFoundation",
            path: "Sources/STUFoundation",
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath("include/stu")],
            cxxSettings: [.headerSearchPath("include/stu")]
        ),
        .testTarget(
            name: "STUFoundationTests",
            dependencies: ["STUFoundation"]
        ),
    ],
    cxxLanguageStandard: .gnucxx20
)
