## 0.2.0 - 22/12/2026
### Removed
* The Android and iOS plugin code. It was the plugin template and nothing called it, so the package is now pure Dart and no longer
  applies the Kotlin Gradle Plugin or needs CocoaPods
* The unused Device Info Plus dependency

### Fixed
* Reading a file that does not exist returns null instead of throwing

## 0.1.1 - 30/12/2025
### Updated
* Dependency updates
* Device Info Plus to v12
* Secure storage expanded to v10
* Flutter Lints to v6

## 0.1.0 - 13/02/2025
### Updated
* Dependency updates
* [Migrate to apply Gradle plugins with the declarative plugins block](https://docs.flutter.dev/release/breaking-changes/flutter-gradle-plugin-apply)
* Support Android Gradle Plugin 8.0.0+

## 0.0.8 - 27/10/2023
### Updated
* Dependency updates

## 0.0.7 - 14/06/2023
### Updated
* Dependency updates

## 0.0.6 - 17/02/2023
### Updated
* Dependency updates

## 0.0.5 - 17/10/2022
### Updated
* Dependency updates

## 0.0.4 - 24/06/2022
### Updated
* Dependencies

## 0.0.3 - 04/04/2022
### Breaking
* Updated the min sdk to 16 on Android

## 0.0.2 - 11/01/2022
### Breaking
* Changed the FlutterFileStorage to FlutterKeyValueFileStorage to match the package name

## 0.0.1 - 11/01/2022
* initial release