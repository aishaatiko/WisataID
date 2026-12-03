// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "WisataIDModules",
    defaultLocalization: "id",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(name: "Common", targets: ["Common"]),
        .library(name: "Data", targets: ["Data"]),
        .library(name: "Home", targets: ["Home"]),
        .library(name: "Detail", targets: ["Detail"]),
        .library(name: "Favorite", targets: ["Favorite"]),
        .library(name: "About", targets: ["About"])
    ],
    dependencies: [
        .package(url: "https://github.com/aishaatiko/WisataIDCore.git", from: "1.0.0"),
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.12.2")
    ],
    targets: [
        // 1. Foundation Module
        .target(
            name: "Common",
            dependencies: [],
            resources: [
                .process("Resources")
            ]
        ),

        // 2. Data Layer Module
        .target(
            name: "Data",
            dependencies: [
                .product(name: "WisataIDCore", package: "WisataIDCore"),
                "Common",
                .product(name: "Alamofire", package: "Alamofire")
            ]
        ),

        // 3. Feature Modules
        .target(
            name: "Home",
            dependencies: [
                .product(name: "WisataIDCore", package: "WisataIDCore"),
                "Common"
            ]
        ),
        .target(
            name: "Detail",
            dependencies: [
                .product(name: "WisataIDCore", package: "WisataIDCore"),
                "Common"
            ]
        ),
        .target(
            name: "Favorite",
            dependencies: [
                .product(name: "WisataIDCore", package: "WisataIDCore"),
                "Common"
            ]
        ),
        .target(
            name: "About",
            dependencies: [
                .product(name: "WisataIDCore", package: "WisataIDCore"),
                "Common"
            ]
        )
    ],
    swiftLanguageModes: [.v5]
)
