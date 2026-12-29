// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "Vocabuild",
  platforms: [.macOS(.v14)],
  targets: [
    .target(name: "VocabuildCore"),
    .executableTarget(name: "Vocabuild", dependencies: ["VocabuildCore"]),
    .testTarget(name: "VocabuildCoreTests", dependencies: ["VocabuildCore"]),
  ]
)
