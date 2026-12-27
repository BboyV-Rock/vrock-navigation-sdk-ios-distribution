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
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationCore.xcframework.zip",
            checksum: "86e779addd452bb999ef4d9b0b528ba7e11892feb015700cccb62cec1fc3ec8d"
        ),
        .binaryTarget(
            name: "VRockNavigationLicense",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationLicense.xcframework.zip",
            checksum: "3ebed42c94e48fe8d6243836e2a2c7733edbd43d3d4476aecd944ad80282b499"
        ),
        .binaryTarget(
            name: "VRockNavigationRoutingOSRM",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationRoutingOSRM.xcframework.zip",
            checksum: "1637b4c51da8dd624c73c3c9657300bcd6225e2c29327fa4f068aee2eaec6e79"
        ),
        .binaryTarget(
            name: "VRockNavigationRoutingGoogle",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationRoutingGoogle.xcframework.zip",
            checksum: "767c2eded83aa7f19968a7d87fb49b5e0e00b9e49c0fd40f16907f0a055a6b78"
        ),
        .binaryTarget(
            name: "VRockNavigationMapLibre",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationMapLibre.xcframework.zip",
            checksum: "b2a6bd12331c8cf2cabc0cee2a4719f2054dd79e9aae2fe373f3a4331d07778e"
        ),
        .binaryTarget(
            name: "VRockNavigationGoogleMaps",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationGoogleMaps.xcframework.zip",
            checksum: "0b1b1edb75915c3ee8ea327c34d9543723f16bd5664cbc36e5d7b1a8ddcb4c8d"
        ),
        .binaryTarget(
            name: "VRockNavigationSwiftUI",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationSwiftUI.xcframework.zip",
            checksum: "1df7891e11e5132862db488a3d69a016acb5154fccb1dbac47e270cb2fdea0ed"
        ),
        .binaryTarget(
            name: "VRockNavigationUIKit",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationUIKit.xcframework.zip",
            checksum: "9c2534b1b88925de6e1c3b7f7a0e7d6401811996646091968fa562a590de4ffe"
        ),
        .binaryTarget(
            name: "VRockNavigationVoice",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationVoice.xcframework.zip",
            checksum: "343f1d0c722d7e1176668c98e8e51437a7bf3b166890cf81a429178c4f345db9"
        ),
        .binaryTarget(
            name: "VRockNavigationSpeedLimitsOSM",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationSpeedLimitsOSM.xcframework.zip",
            checksum: "fd18399f5a5e05cdbaa9c691c40e9a33b631373451788ca23e1ccb24c41b9743"
        ),
        .binaryTarget(
            name: "VRockNavigationNetworking",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.3/VRockNavigationNetworking.xcframework.zip",
            checksum: "6d1c4b1809e85b204bd9ba9d93323f36b4f60fe34ee4eb9eb562759e08fc456b"
        ),
    ]
)
