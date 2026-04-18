// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorCriticalAlerts",
    platforms: [.iOS(.v14)],
    products: [
        .library(
            name: "CapacitorCriticalAlerts",
            targets: ["CapacitorCriticalAlerts"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", branch: "main")
    ],
    targets: [
        .target(
            name: "CapacitorCriticalAlerts",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm")
            ],
            path: "ios/Sources/CriticalAlertsPlugin")
    ]
)
