// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DeepSeekDesktop",
    platforms: [.macOS(.v12)],
    products: [
        .executable(name: "DeepSeekDesktop", targets: ["DeepSeekDesktop"])
    ],
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.6.4")
    ],
    targets: [
        .executableTarget(
            name: "DeepSeekDesktop",
            dependencies: ["Alamofire"],
            path: "Sources",
            resources: [.process("Resources")]
        )
    ]
)