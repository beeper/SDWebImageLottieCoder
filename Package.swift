// swift-tools-version:5.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SDWebImageLottieCoder",
    platforms: [
        .macOS(.v10_11), .iOS(.v9), .tvOS(.v9), .watchOS(.v2)
    ],
    products: [
        // Products define the executables and libraries produced by a package, and make them visible to other packages.
        .library(
            name: "SDWebImageLottieCoder",
            targets: ["SDWebImageLottieCoder"]),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        // .package(url: /* package url */, from: "1.0.0"),
       .package(url: "https://github.com/SDWebImage/SDWebImage.git", from: "5.17.0"),
       .package(url: "https://github.com/beeper/librlottie-Xcode.git", .revision("ff26d617287483f3b9cacece3393529b19486a91"))
    ],
    targets: [
        // Targets are the basic building blocks of a package. A target can define a module or a test suite.
        // Targets can depend on other targets in this package, and on products in packages which this package depends on.
        .target(
            name: "SDWebImageLottieCoder",
            dependencies: ["SDWebImage", "librlottie"],
            path: ".",
            sources: ["SDWebImageLottieCoder/Classes"],
            publicHeadersPath: "SDWebImageLottieCoder/Classes"
        )
    ]
)
