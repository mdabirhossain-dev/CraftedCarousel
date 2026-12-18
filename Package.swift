// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "CraftedCarousel",
    platforms: [.iOS("18.6"), .macOS("15.6"), .visionOS("26.5")],
    products: [.library(name: "CraftedCarousel", targets: ["CraftedCarousel"])],
    targets: [
        .binaryTarget(
            name: "CraftedCarousel",
            url: "https://github.com/mdabirhossain-dev/CraftedCarousel/releases/download/1.0.0/CraftedCarousel-1.0.0.xcframework.zip",
            checksum: "ee9217fd6ffc5b306918233ba2e82e5637a47622dab53c7e59b914378f243096"
        )
    ]
)
