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
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationCore.xcframework.zip",
            checksum: "644fc0fd3d1a265475ec9855b3cc19c948398bf6f60610b75ba07562f85ee997"
        ),
        .binaryTarget(
            name: "VRockNavigationLicense",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationLicense.xcframework.zip",
            checksum: "7c0611c852efffeb5c460903078238ae7441822fef3665151e58005262af64b0"
        ),
        .binaryTarget(
            name: "VRockNavigationRoutingOSRM",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationRoutingOSRM.xcframework.zip",
            checksum: "e5ea016ef1e8e6cdba7f509ba6091569536ca28569afa86670ba139f3e1c2566"
        ),
        .binaryTarget(
            name: "VRockNavigationRoutingGoogle",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationRoutingGoogle.xcframework.zip",
            checksum: "0e55bd877484eb5bb76d400aa05c3c07bfd1066f5204623a2ca36e4ca9e66137"
        ),
        .binaryTarget(
            name: "VRockNavigationMapLibre",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationMapLibre.xcframework.zip",
            checksum: "baa86b4adf532fed4e6e6d7df0df6db2020c7be98a314dfa2d8c286b6926d8a6"
        ),
        .binaryTarget(
            name: "VRockNavigationGoogleMaps",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationGoogleMaps.xcframework.zip",
            checksum: "a4efee9d53cf322d9875db20aaa50df377fd2cd5beb904a84ac4db1d7a880783"
        ),
        .binaryTarget(
            name: "VRockNavigationSwiftUI",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationSwiftUI.xcframework.zip",
            checksum: "3e6bc0c911ff39f34fd8ed04e394933847ea884235268c767b09955e3896eb59"
        ),
        .binaryTarget(
            name: "VRockNavigationUIKit",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationUIKit.xcframework.zip",
            checksum: "0d3bb22b8c9205235454a71724a731246a9e434de59602660b4dbeec51260324"
        ),
        .binaryTarget(
            name: "VRockNavigationVoice",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationVoice.xcframework.zip",
            checksum: "569596e7d123d69ae58d0a9c431edd8e51e7f7161877455fb892b4b2c77a4b39"
        ),
        .binaryTarget(
            name: "VRockNavigationSpeedLimitsOSM",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationSpeedLimitsOSM.xcframework.zip",
            checksum: "c2b78fde78ba7c9c1b07656bdd9eaef3bf180114c3538d8768a8cb9704fbf5e5"
        ),
        .binaryTarget(
            name: "VRockNavigationNetworking",
            url: "https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution/releases/download/0.1.1/VRockNavigationNetworking.xcframework.zip",
            checksum: "eb8ef3eb8cb72f513b929c91a6ac5a5789bb89b512237ddf934b770a70e12126"
        ),
    ]
)
