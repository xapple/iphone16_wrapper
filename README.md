# Device Wrapper

A Flutter package to wrap pages with realistic iPhone 16 Pro frames. Features status bar and dynamic island

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  iphone16_wrapper: ^1.0.0
```

Then run:

```bash
flutter pub get
```

## Usage

Wrap your MaterialApp with `iPhoneWrapper` for web preview:

```dart
import 'package:device_wrapper/device_wrapper.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: iPhoneWrapper(
        child: MyHomePage(),
      ),
    );
  }
}
```

## Device Specifications

| Device | Logical Resolution | Pixel Ratio | Aspect Ratio |
|--------|-------------------|-------------|--------------|
| iPhone 16 Pro | 393 × 852 | 3.0 | 9:19.5 |
