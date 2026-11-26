// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PradoAdmobAdapter",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "PradoAdmobAdapter",
            targets: ["PradoAdmobAdapterTarget"]
        )
    ],
    dependencies: [
            .package(url: "https://github.com/Prado-SDK/prado-sdk-swift-package.git", from: "11.0.0"),
            .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", "12.0.0"..<"14.0.0")
        ],
    targets: [
        
        .target(
            name: "PradoAdmobAdapterTarget",
            dependencies: [
                .product(name: "PradoSDK", package: "prado-sdk-swift-package"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
                "PradoAdmobAdapter"
            ]
        ),
        .binaryTarget(
            name: "PradoAdmobAdapter",
            url: "https://github.com/Prado-SDK/prado-ios-frameworks/raw/refs/heads/main/mediation/admob/3.0.0/PradoAdmobAdapter.zip",
            checksum: "cefba01bb4610a526468f7134298a372217a3616d160dfd8644a0ee9eeef9f81"
        )
    ]
)
