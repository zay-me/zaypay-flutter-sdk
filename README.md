# Zay Pay Flutter SDK

Flutter plugin for integrating Zay Pay into your Flutter mobile application.

## Platform Support

| Platform | Support |
|----------|---------|
| iOS      | ✅      |
| Android  | ✅      |

## Installation

Add this to your package's `pubspec.yaml` file:
```yaml
dependencies:
  zaypay_flutter:
    git:
      url: https://github.com/zay-me/zaypay-flutter-sdk.git
      ref: main  # or specify a version tag
```

Then run:
```bash
flutter pub get
```

# iOS Setup
## 1. Add Zay Pay Pod Source
Since the Zay Pay iOS SDK is not published to CocoaPods CDN, you need to add the pod source directly to your ios/Podfile:

```ruby 
# ios/Podfile

platform :ios, '16.0'

target 'Runner' do
  use_frameworks!
  use_modular_headers!

  flutter_install_all_ios_pods File.dirname(File.realpath(__FILE__))
  
  # Explicitly add Zay Pay dependency
  pod 'ZayPay', :git => 'https://github.com/zay-me/zaypay-ios-sdk.git'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
  end
end
```

## 2. Install Pods
```bash
cd ios
pod install
cd ..
```

## 3. Update iOS Deployment Target
Ensure your iOS deployment target is at least 16.0 in ios/Podfile:
```ruby
platform :ios, '16.0'
```

# Android Setup
No additional work for Android.

# Usage
```dart
import 'package:flutter/material.dart';
import 'package:zaypay_flutter/zaypay.dart';

class SomeScreen extends StatelessWidget {
  const SomeScreen({super.key});

  Future<void> _launchZayPay(BuildContext context) async {
    try {
      await ZayPay().launch(
        context, // Important: must be a Navigator context
        apiKey: 'your_api_key',
        withdrawAddress: 'your_solana_address',
        options: ZayPayOptions(
          showDepositModeSwitcher: true,
          startingDepositMode: ZayPayStartingDepositMode.fiat,
          fiatDepositInitialState: ZayPayFiatDepositInitialState(
            currency: "AED",
            amount: 100.0
          )
        )
      );
    } catch (e) {
      print('Error occurred: $e');
      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Some Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _launchPayment(context),
          child: const Text('Start Zay Pay'),
        ),
      ),
    );
  }
}
```