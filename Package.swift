// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "ChromeProfileGenerator",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "ChromeProfileGenerator",
            path: "Sources/ChromeProfileGenerator"
        )
    ]
)
