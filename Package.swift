// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "LiquidGlassMac",
    platforms: [
        .macOS(.v15)
    ],
    targets: [
        .executableTarget(
            name: "LiquidGlassMac"
        )
    ]
)