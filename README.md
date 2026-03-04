# iPhone 16 Wrapper

A Flutter package to wrap pages with a realistic iPhone 16 Pro frame. Features a status bar and the dynamic island. Auto-deactivates on mobile devices. The status bar will become white when dark mode is enabled. Supports an iOS 26-like URL bar similar to the one shown in Safari.

Inspired by [device_wrapper](https://github.com/naenmad/device_wrapper).

## Screenshot

![demo.png](doc/demo.png)

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  iphone16_wrapper:
    git:
      url: https://github.com/xapple/iphone16_wrapper.git
      ref: v1.0.1
```

Then run:

```bash
flutter pub get
```

## Usage

Wrap your app with `IPhone16Wrapper`:

```dart
import 'package:iphone16_wrapper/iphone16_wrapper.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: IPhone16Wrapper(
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