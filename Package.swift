// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "vrock-navigation-ios-distribution",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "VRockNavigationCore", targets: ["VRockNavigationCoreSupport"]),
        .library(name: "VRockNavigationLicense", targets: ["VRockNavigationLicenseSupport"]),
        .library(name: "VRockNavigationRoutingOSRM", targets: ["VRockNavigationRoutingOSRMSupport"]),
        .library(name: "VRockNavigationRoutingGoogle", targets: ["VRockNavigationRoutingGoogleSupport"]),
        .library(name: "VRockNavigationMapLibre", targets: ["VRockNavigationMapLibreSupport"]),
        .library(name: "VRockNavigationGoogleMaps", targets: ["VRockNavigationGoogleMapsSupport"]),
        .library(name: "VRockNavigationSwiftUI", targets: ["VRockNavigationSwiftUISupport"]),
        .library(name: "VRockNavigationUIKit", targets: ["VRockNavigationUIKitSupport"]),
        .library(name: "VRockNavigationVoice", targets: ["VRockNavigationVoiceSupport"]),
        .library(name: "VRockNavigationSpeedLimitsOSM", targets: ["VRockNavigationSpeedLimitsOSMSupport"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Moya/Moya.git", exact: "15.0.3"),
        .package(url: "https://github.com/Alamofire/Alamofire.git", exact: "5.12.2"),
        .package(url: "https://github.com/maplibre/maplibre-gl-native-distribution.git", exact: "6.31.0"),
        .package(url: "https://github.com/googlemaps/ios-maps-sdk.git", exact: "11.2.0"),
    ],
    targets: [
        .target(name: "VRockNavigationBuildConfiguration"),
        .target(
            name: "VRockNavigationResources",
            resources: [
                .copy("Resources/vrock-navigation-ios-sdk_VRockNavigationCore.bundle"),
                .copy("Resources/vrock-navigation-ios-sdk_VRockNavigationGoogleMaps.bundle"),
                .copy("Resources/vrock-navigation-ios-sdk_VRockNavigationLicense.bundle"),
                .copy("Resources/vrock-navigation-ios-sdk_VRockNavigationMapLibre.bundle"),
                .copy("Resources/vrock-navigation-ios-sdk_VRockNavigationRoutingGoogle.bundle"),
                .copy("Resources/vrock-navigation-ios-sdk_VRockNavigationRoutingOSRM.bundle"),
                .copy("Resources/vrock-navigation-ios-sdk_VRockNavigationVoice.bundle"),
            ]
        ),
        .target(
            name: "VRockNavigationCoreSupport",
            dependencies: [
                "VRockNavigationCore",
                "VRockNavigationLicenseSupport",
                "VRockNavigationResources",
            ]
        ),
        .target(
            name: "VRockNavigationLicenseSupport",
            dependencies: [
                "VRockNavigationLicense",
                "VRockNavigationNetworkingSupport",
                "VRockNavigationBuildConfiguration",
                "VRockNavigationResources",
            ]
        ),
        .target(
            name: "VRockNavigationRoutingOSRMSupport",
            dependencies: [
                "VRockNavigationRoutingOSRM",
                "VRockNavigationCoreSupport",
                "VRockNavigationLicenseSupport",
                "VRockNavigationNetworkingSupport",
                .product(name: "Moya", package: "moya"),
                "VRockNavigationResources",
            ]
        ),
        .target(
            name: "VRockNavigationRoutingGoogleSupport",
            dependencies: [
                "VRockNavigationRoutingGoogle",
                "VRockNavigationCoreSupport",
                "VRockNavigationLicenseSupport",
                "VRockNavigationNetworkingSupport",
                .product(name: "Moya", package: "moya"),
                "VRockNavigationResources",
            ]
        ),
        .target(
            name: "VRockNavigationMapLibreSupport",
            dependencies: [
                "VRockNavigationMapLibre",
                "VRockNavigationCoreSupport",
                .product(name: "MapLibre", package: "maplibre-gl-native-distribution"),
                "VRockNavigationResources",
            ]
        ),
        .target(
            name: "VRockNavigationGoogleMapsSupport",
            dependencies: [
                "VRockNavigationGoogleMaps",
                "VRockNavigationCoreSupport",
                .product(name: "GoogleMaps", package: "ios-maps-sdk"),
                "VRockNavigationResources",
            ]
        ),
        .target(
            name: "VRockNavigationSwiftUISupport",
            dependencies: [
                "VRockNavigationSwiftUI",
                "VRockNavigationCoreSupport",
            ]
        ),
        .target(
            name: "VRockNavigationUIKitSupport",
            dependencies: [
                "VRockNavigationUIKit",
                "VRockNavigationCoreSupport",
            ]
        ),
        .target(
            name: "VRockNavigationVoiceSupport",
            dependencies: [
                "VRockNavigationVoice",
                "VRockNavigationCoreSupport",
                "VRockNavigationResources",
            ]
        ),
        .target(
            name: "VRockNavigationSpeedLimitsOSMSupport",
            dependencies: [
                "VRockNavigationSpeedLimitsOSM",
                "VRockNavigationCoreSupport",
                "VRockNavigationLicenseSupport",
                "VRockNavigationNetworkingSupport",
                .product(name: "Moya", package: "moya"),
            ]
        ),
        .target(
            name: "VRockNavigationNetworkingSupport",
            dependencies: [
                "VRockNavigationNetworking",
                .product(name: "Moya", package: "moya"),
                .product(name: "Alamofire", package: "alamofire"),
            ]
        ),
        .binaryTarget(
            name: "VRockNavigationCore",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationCore.xcframework.zip",
            checksum: "141d66260b87d770d540ddaa0322302707aae61f78bcd04365d6a2d309c60281"
        ),
        .binaryTarget(
            name: "VRockNavigationLicense",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationLicense.xcframework.zip",
            checksum: "d6a630e4c731e000315bffe5f909c3170e263fdbe61dc06074753b8c739753f9"
        ),
        .binaryTarget(
            name: "VRockNavigationRoutingOSRM",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationRoutingOSRM.xcframework.zip",
            checksum: "f329020de2a671cd51fa55bd576011ef904cbaa1870928904616601fbbe0868e"
        ),
        .binaryTarget(
            name: "VRockNavigationRoutingGoogle",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationRoutingGoogle.xcframework.zip",
            checksum: "485cf4f7c3505f6cb24e7cf7d1f1d391a4c44e0e8ee9094f6d18bcd667683a10"
        ),
        .binaryTarget(
            name: "VRockNavigationMapLibre",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationMapLibre.xcframework.zip",
            checksum: "ba943cdce8693eb220d36ad85a2fc8999256ac7b9e4452d3a1541800120ea1a7"
        ),
        .binaryTarget(
            name: "VRockNavigationGoogleMaps",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationGoogleMaps.xcframework.zip",
            checksum: "a85c3fb84be493c40ab6ed9e0268041a47affa0483154478b12257099df39a69"
        ),
        .binaryTarget(
            name: "VRockNavigationSwiftUI",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationSwiftUI.xcframework.zip",
            checksum: "5a774c0cbf2ae6988f94dc9a9d028b72f376c2d370048d569007f2ed6481d8ed"
        ),
        .binaryTarget(
            name: "VRockNavigationUIKit",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationUIKit.xcframework.zip",
            checksum: "62f4d4089a556485cc1f5b5b9672c441d7dfbaba259f0961f2eac2546e1399d7"
        ),
        .binaryTarget(
            name: "VRockNavigationVoice",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationVoice.xcframework.zip",
            checksum: "5b48bb70b7750120b28b690344a6b19cb87ec56d3385f546ec76dd6c2572196f"
        ),
        .binaryTarget(
            name: "VRockNavigationSpeedLimitsOSM",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationSpeedLimitsOSM.xcframework.zip",
            checksum: "d9e9a9b0c1064c043a5435855cdd7f3aeb64eca994c0d424a73469cd5e908efb"
        ),
        .binaryTarget(
            name: "VRockNavigationNetworking",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.2/VRockNavigationNetworking.xcframework.zip",
            checksum: "cdf07feab5ab4bdd77af02c86b8438d4d7fce8c1a16f6283c2f754207c680665"
        ),
    ]
)
