// swift-tools-version: 5.8

// Swift Playgrounds App manifest. Do not rename "AppModule".
import PackageDescription
import AppleProductTypes

let package = Package(
    name: "TradeLite",
    platforms: [
        .iOS("16.0")
    ],
    products: [
        .iOSApplication(
            name: "TradeLite",
            targets: ["AppModule"],
            bundleIdentifier: "com.example.TradeLite",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .star),
            accentColor: .presetColor(.green),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "."
        )
    ]
)
