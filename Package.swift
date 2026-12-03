// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "ColorArt",
    platforms: [
        .iOS(.v12),
        .tvOS(.v12)
    ],
    products: [
        .library(name: "ColorArt", targets: ["ColorArt"])
    ],
    targets: [
        // Only the library classes; the rest of ColorArt/ is the demo app.
        // There's no ColorArt.h umbrella header, so every header in Classes
        // makes up the module.
        .target(
            name: "ColorArt",
            path: "ColorArt/Classes",
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("QuartzCore")
            ]
        )
    ]
)
