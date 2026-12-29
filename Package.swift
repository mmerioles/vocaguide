// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "Vocaguide",
  platforms: [.macOS(.v14)],
  targets: [
    .target(name: "VocaguideCore"),
    .executableTarget(name: "Vocaguide", dependencies: ["VocaguideCore"]),
    .testTarget(name: "VocaguideCoreTests", dependencies: ["VocaguideCore"]),
  ]
)
