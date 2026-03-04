# iPhone 16 Wrapper

A Flutter package to wrap pages with a realistic iPhone 16 Pro frame. Features status bar and dynamic island. Auto-deactivates on mobile devices. Status bar will become white when dark mode is enabled.

Inspired by [device_wrapper](https://github.com/naenmad/device_wrapper).

## Screenshot

![demo.png](doc/demo.png)

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  iphone16_wrapper: ^0.1.0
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