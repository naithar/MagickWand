// swift-tools-version:4.0

// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "MagickWand",
    products: [
        .library(
            name: "MagickWand",
            targets: ["MagickWand"]
        )
    ],
    targets: [
        // Target CMagickWand (wrapper C)
        .target(
            name: "CMagickWand",
            dependencies: [],
            path: "Sources/CMagickWand",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("/opt/homebrew/include/ImageMagick-7"),
                .headerSearchPath("/opt/homebrew/include"),
                .headerSearchPath("/usr/local/include")
            ],
            linkerSettings: [
                .linkedLibrary("MagickWand-7.Q16HDRI"),
                .linkedLibrary("MagickCore-7.Q16HDRI")
            ]
        ),
        // Target Swift wrapper
        .target(
            name: "MagickWand",
            dependencies: ["CMagickWand"],
            path: "Sources/MagickWand"
        ),
        // Tests (opcional)
        .testTarget(
            name: "MagickWandTests",
            dependencies: ["MagickWand"]
        )
    ]
)
/*
import PackageDescription

let package = Package(
    name: "MagickWand",
    products: [
        .library(name: "MagickWand", targets: ["MagickWand"])
    ],
    targets: [
        .target(name: "CMagickWand", dependencies: []),
        .target(name: "MagickWand", dependencies: ["CMagickWand"]),
        .testTarget(
            name: "MagickWandTests",
            dependencies: ["MagickWand"]
        ),
    ]
)
*/
