# VRock Navigation SDK for iOS

[VRock Navigation](https://vrocknavigation.com/?utm_source=github&utm_medium=referral&utm_campaign=ios_sdk) · [Interactive demo](https://vrocknavigation.com/?utm_source=github&utm_medium=referral&utm_campaign=ios_sdk#demo) · [iOS integration guide](https://vrocknavigation.com/ios-navigation-sdk/?utm_source=github&utm_medium=referral&utm_campaign=ios_sdk) · [Plans and pricing](https://vrocknavigation.com/?utm_source=github&utm_medium=referral&utm_campaign=ios_sdk#pricing)

The public Swift package for VRock Navigation. It provides turn-by-turn navigation for SwiftUI and UIKit, OSRM and Google Routes, and MapLibre and Google Maps. Xcode downloads the versioned XCFrameworks directly from GitHub Releases. [iOS example app](https://github.com/BboyV-Rock/vrock-navigation-ios-example)

## Requirements

- iOS 17 or later.
- Xcode 27.2 or newer with Swift tools 6.4.
- The package supports arm64 on iPhone and arm64 and x86_64 on iOS Simulator.

You can download the package and evaluate routing in Debug without a VRock activation key or access to the private SDK repository. Release apps require an iOS activation key registered to their bundle identifier. Google Maps and Google Routes require your own Google API key.

Starting with 0.1.3, the SDK uses `https://api.vrocknavigation.com/v1/licenses/activate` and the new signing public key. For release builds, issue an activation key for your app in the [VRock cabinet](https://vrocknavigation.com/cabinet/). Activation keys issued on Render belong to a separate database.

## Add the package

In Xcode, choose **File → Add Package Dependencies** and enter the package URL. Select release `0.1.3` and add the products used by your app target.

```text
https://github.com/BboyV-Rock/vrock-navigation-sdk-ios-distribution.git
```

| Product | Provides |
| --- | --- |
| `VRockNavigationCore` | `NavigationSession`, route and location models, progress, arrival and rerouting. |
| `VRockNavigationSwiftUI` | Ready-made SwiftUI screen. |
| `VRockNavigationUIKit` | Ready-made UIKit controller. |
| `VRockNavigationRoutingOSRM` | OSRM routing, custom endpoints, headers, query options and response decoders. |
| `VRockNavigationMapLibre` | MapLibre route planning, styles and trip rendering. |
| `VRockNavigationRoutingGoogle` | Google Routes driving requests, waypoints, route preferences and localized instructions. |
| `VRockNavigationGoogleMaps` | Google Maps route planning, styles and trip rendering. |
| `VRockNavigationVoice` | Spoken maneuver and arrival guidance. |
| `VRockNavigationSpeedLimitsOSM` | Posted speed limits through an Overpass endpoint. |
| `VRockNavigationLicense` | Release activation and license refresh. |

For a first trip, add `VRockNavigationCore`, one UI product, `VRockNavigationRoutingOSRM` and `VRockNavigationMapLibre`. Follow the example README for live GPS, Tap to drive, a custom navigation screen, and Google configuration. [Integration examples](https://github.com/BboyV-Rock/vrock-navigation-ios-example#use-the-sdk-in-your-app)
