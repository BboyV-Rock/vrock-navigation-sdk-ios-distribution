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
        .target(name: "VRockNavigationCoreSupport", dependencies: ["VRockNavigationCore", "VRockNavigationLicenseSupport", "VRockNavigationResources"]),
        .target(name: "VRockNavigationLicenseSupport", dependencies: ["VRockNavigationLicense", "VRockNavigationNetworkingSupport", "VRockNavigationBuildConfiguration", "VRockNavigationResources"]),
        .target(name: "VRockNavigationNetworkingSupport", dependencies: ["VRockNavigationNetworking", .product(name: "Moya", package: "Moya"), .product(name: "Alamofire", package: "Alamofire")]),
        .target(name: "VRockNavigationRoutingOSRMSupport", dependencies: ["VRockNavigationRoutingOSRM", "VRockNavigationCoreSupport", "VRockNavigationLicenseSupport", "VRockNavigationNetworkingSupport", .product(name: "Moya", package: "Moya"), "VRockNavigationResources"]),
        .target(name: "VRockNavigationRoutingGoogleSupport", dependencies: ["VRockNavigationRoutingGoogle", "VRockNavigationCoreSupport", "VRockNavigationLicenseSupport", "VRockNavigationNetworkingSupport", .product(name: "Moya", package: "Moya"), "VRockNavigationResources"]),
        .target(name: "VRockNavigationMapLibreSupport", dependencies: ["VRockNavigationMapLibre", "VRockNavigationCoreSupport", .product(name: "MapLibre", package: "maplibre-gl-native-distribution"), "VRockNavigationResources"]),
        .target(name: "VRockNavigationGoogleMapsSupport", dependencies: ["VRockNavigationGoogleMaps", "VRockNavigationCoreSupport", .product(name: "GoogleMaps", package: "ios-maps-sdk"), "VRockNavigationResources"]),
        .target(name: "VRockNavigationSwiftUISupport", dependencies: ["VRockNavigationSwiftUI", "VRockNavigationCoreSupport"]),
        .target(name: "VRockNavigationUIKitSupport", dependencies: ["VRockNavigationUIKit", "VRockNavigationCoreSupport"]),
        .target(name: "VRockNavigationVoiceSupport", dependencies: ["VRockNavigationVoice", "VRockNavigationCoreSupport", "VRockNavigationResources"]),
        .target(name: "VRockNavigationSpeedLimitsOSMSupport", dependencies: ["VRockNavigationSpeedLimitsOSM", "VRockNavigationCoreSupport", "VRockNavigationLicenseSupport", "VRockNavigationNetworkingSupport", .product(name: "Moya", package: "Moya")]),
        .binaryTarget(
            name: "VRockNavigationCore",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationCore.xcframework.zip",
            checksum: "36b1216b918c2a3e46ac6b60d7594f52a47e58ac136dbeb4d9bedadc75fffa21"
        ),
        .binaryTarget(
            name: "VRockNavigationLicense",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationLicense.xcframework.zip",
            checksum: "4450cd93a49df56a9bb15db7970ddf6de519410d578e16974c62669391e5d8ff"
        ),
        .binaryTarget(
            name: "VRockNavigationNetworking",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationNetworking.xcframework.zip",
            checksum: "9dff9f5686b41d719cc153d88e028404250bb369affa99410521785e33c9eff0"
        ),
        .binaryTarget(
            name: "VRockNavigationRoutingOSRM",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationRoutingOSRM.xcframework.zip",
            checksum: "3e2fcad1af223fc2755f3d48b91834d6e1a55e19eb0efcd9befeab1ffb86f8f3"
        ),
        .binaryTarget(
            name: "VRockNavigationRoutingGoogle",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationRoutingGoogle.xcframework.zip",
            checksum: "61cbfef423b65b8717f80b3f98c944a407a106ab97e686e0aaceeef0381a0903"
        ),
        .binaryTarget(
            name: "VRockNavigationMapLibre",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationMapLibre.xcframework.zip",
            checksum: "345e06426428525af14f0fcd7b8b2ccdf3fcddeea275bff98590ce478d83ad0d"
        ),
        .binaryTarget(
            name: "VRockNavigationGoogleMaps",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationGoogleMaps.xcframework.zip",
            checksum: "4aa13490cc54553c1919b07e8fcfb63e887c8a40cf1f42a785f879381bf0e1a6"
        ),
        .binaryTarget(
            name: "VRockNavigationSwiftUI",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationSwiftUI.xcframework.zip",
            checksum: "6190a78ffc9146adcf9946054b6d689d94d16a162483ed5a745781089ff00bdc"
        ),
        .binaryTarget(
            name: "VRockNavigationUIKit",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationUIKit.xcframework.zip",
            checksum: "cf0b63ce34fbf6c3ffa88a39f4472690f4f26f94cdb9602723160ca660f2a2fd"
        ),
        .binaryTarget(
            name: "VRockNavigationVoice",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationVoice.xcframework.zip",
            checksum: "b82e2aef098c3b8f5a5bac5a2bbc13a8f973e328c24eb20f711f75059061e790"
        ),
        .binaryTarget(
            name: "VRockNavigationSpeedLimitsOSM",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.0/VRockNavigationSpeedLimitsOSM.xcframework.zip",
            checksum: "ab1e85ac99def2dbbbe9ea72f9e89fac8e0da1877b9101a783b330ab513c7320"
        ),
    ]
)
