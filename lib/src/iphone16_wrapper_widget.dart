import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Wraps a child widget in a realistic iPhone 16 Pro device frame.
///
/// Designed for web and desktop previews. Displays a photo-realistic
/// PNG frame overlay with a status bar, on a subtle checkered background.
///
/// Example:
/// ```dart
/// IPhone16Wrapper(
///   child: MyApp(),
/// )
/// ```
class IPhone16Wrapper extends StatefulWidget {
  /// The widget to display inside the device frame.
  final Widget child;

  /// Whether the wrapper starts enabled. Defaults to `true`.
  final bool enabled;

  /// Background color behind the checkered pattern.
  /// Defaults to a dark grey.
  final Color backgroundColor;

  /// Optional URL text to display in a Safari-style address bar
  /// at the bottom of the screen. When `null`, no URL bar is shown.
  final String? urlBar;

  const IPhone16Wrapper({
    super.key,
    required this.child,
    this.enabled = true,
    this.backgroundColor = const Color(0xFF1A1A1A),
    this.urlBar,
  });

  @override
  State<IPhone16Wrapper> createState() => _IPhone16WrapperState();
}

class _IPhone16WrapperState extends State<IPhone16Wrapper> {
  late bool _enabled;

  /// Whether the child content is ready to be shown. Deferred by one frame
  /// so the FittedBox is laid out before any focusable children exist —
  /// prevents a Flutter web crash where focus traversal runs before layout.
  bool _childReady = false;

  // iPhone 16 Pro logical dimensions.
  static const double _screenWidth = 393;
  static const double _screenHeight = 852;
  static const double _borderWidth = 12;
  static const double _frameWidth = _screenWidth + _borderWidth * 2; // 417
  static const double _frameHeight = _screenHeight + _borderWidth * 2; // 876
  static const double _cornerRadius = 70;
  static const double _statusBarHeight = 54;

  @override
  void initState() {
    super.initState();
    _enabled = widget.enabled;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => _childReady = true);
    });
  }

  @override
  void didUpdateWidget(IPhone16Wrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.enabled != widget.enabled) {
      _enabled = widget.enabled;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_enabled) return widget.child;

    // Disable frame on small screens (mobile devices).
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < _frameWidth + 40) return widget.child;

    return Material(
      color: widget.backgroundColor,
      child: Stack(
        children: [
          // Checkered background.
          Positioned.fill(
            child: CustomPaint(
              painter: _GridPatternPainter(
                color: Colors.white.withValues(alpha: 0.03),
              ),
            ),
          ),

          // Centered device frame.
          Center(
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(
                width: _frameWidth,
                height: _frameHeight,
                child: Stack(
                  children: [
                    // App content clipped to screen area.
                    Positioned(
                      left: _borderWidth,
                      top: _borderWidth,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(_cornerRadius),
                        child: SizedBox(
                          width: _screenWidth,
                          height: _screenHeight,
                          child: MediaQuery(
                            data: const MediaQueryData(
                              size: Size(_screenWidth, _screenHeight),
                              devicePixelRatio: 3.0,
                              padding: EdgeInsets.only(top: _statusBarHeight),
                            ),
                            child: _childReady
                              ? widget.child
                              : const SizedBox.shrink(),
                          ),
                        ),
                      ),
                    ),

                    // Status bar overlay.
                    Positioned(
                      left: _borderWidth,
                      top: _borderWidth + 5,
                      right: _borderWidth,
                      height: 59,
                      child: IgnorePointer(child: _buildStatusBar()),
                    ),

                    // URL bar overlay.
                    if (widget.urlBar != null)
                      Positioned(
                        left: _borderWidth,
                        right: _borderWidth,
                        bottom: _borderWidth + 20,
                        child: IgnorePointer(child: _buildUrlBar()),
                      ),

                    // PNG frame overlay.
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Image.asset(
                          'assets/images/iphone16pro_black.png',
                          package: 'iphone16_wrapper',
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom toolbar.
          Positioned(
            left: 0,
            right: 0,
            bottom: 24,
            child: _buildToolbar(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBar() {
    const double iconHeight = 28.0;
    const double iconTop = 22.0;

    // Use white icons on dark themes, black icons on light.
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final prefix = isDark ? 'white' : 'black';

    return Stack(
      children: [
        Positioned(
          top: iconTop,
          left: 42,
          child: Image.asset(
            'assets/images/iphone_status_bar_${prefix}_left.png',
            package: 'iphone16_wrapper',
            height: iconHeight,
            fit: BoxFit.fitHeight,
          ),
        ),
        Positioned(
          top: iconTop,
          right: 32,
          child: Image.asset(
            'assets/images/iphone_status_bar_${prefix}_right.png',
            package: 'iphone16_wrapper',
            height: iconHeight,
            fit: BoxFit.fitHeight,
          ),
        ),
      ],
    );
  }

  Widget _buildUrlBar() {
    return Center(
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.75),
          borderRadius: BorderRadius.circular(17),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.urlBar!,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF5A5A5E),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolbar() {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: TextButton.icon(
          onPressed: () => setState(() => _enabled = false),
          icon: const Icon(Icons.close, size: 14, color: Colors.white70),
          label: const Text(
            'Remove frame',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ),
    );
  }
}

/// Paints a subtle grid pattern.
class _GridPatternPainter extends CustomPainter {
  final Color color;

  _GridPatternPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;

    const spacing = 30.0;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPatternPainter oldDelegate) =>
      color != oldDelegate.color;
}
