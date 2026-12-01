import 'dart:io';
import 'dart:ui';

import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ThemeConfig {
  final bool dynamicColors;
  final bool pitchBlack;

  ThemeConfig({this.dynamicColors = false, this.pitchBlack = false});

  ThemeConfig copyWith({bool? dynamicColors, bool? pitchBlack}) {
    return ThemeConfig(
      dynamicColors: dynamicColors ?? this.dynamicColors,
      pitchBlack: pitchBlack ?? this.pitchBlack,
    );
  }
}

class AppTheme {
  static final ValueNotifier<ThemeConfig> configNotifier = ValueNotifier(
    ThemeConfig(),
  );

  final Color _color = const Color(0xFF39FF14);
  final ColorScheme? _scheme;

  AppTheme({ColorScheme? colorScheme}) : _scheme = colorScheme;

  ThemeData get light => _themeBuilder(Brightness.light);
  ThemeData get dark => _themeBuilder(Brightness.dark);

  ThemeData _themeBuilder(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    var theme = _scheme == null
        ? ColorScheme.fromSeed(seedColor: _color, brightness: brightness)
        : _properDynamicColors(_scheme!, brightness);

    if (isDark) {
      theme = theme.copyWith(
        primary: _scheme == null ? const Color(0xFF39FF14) : theme.primary,
        onPrimary: _scheme == null ? const Color(0xFF071006) : theme.onPrimary,
        primaryContainer: _scheme == null
            ? const Color(0xFF193B1D)
            : theme.primaryContainer,
        onPrimaryContainer: _scheme == null
            ? const Color(0xFFC5FFC0)
            : theme.onPrimaryContainer,
        secondary: _scheme == null ? const Color(0xFF00D68F) : theme.secondary,
        onSecondary: _scheme == null
            ? const Color(0xFF002116)
            : theme.onSecondary,
        secondaryContainer: _scheme == null
            ? const Color(0xFF123B2C)
            : theme.secondaryContainer,
        onSecondaryContainer: _scheme == null
            ? const Color(0xFFB0F5D4)
            : theme.onSecondaryContainer,
        tertiary: _scheme == null ? const Color(0xFFD1FA70) : theme.tertiary,
        surface: const Color(0xFF0A0F0B),
        onSurface: const Color(0xFFE8F3E9),
        surfaceDim: const Color(0xFF080C09),
        surfaceBright: const Color(0xFF202A22),
        surfaceContainerLowest: const Color(0xFF070B08),
        surfaceContainerLow: const Color(0xFF0E1510),
        surfaceContainer: const Color(0xFF121B14),
        surfaceContainerHigh: const Color(0xFF19251B),
        surfaceContainerHighest: const Color(0xFF202D22),
        outline: const Color(0xFF536657),
        outlineVariant: const Color(0xFF29392D),
      );
    } else {
      theme = theme.copyWith(
        primary: _scheme == null ? const Color(0xFF167D2B) : theme.primary,
        onPrimary: _scheme == null ? Colors.white : theme.onPrimary,
        primaryContainer: _scheme == null
            ? const Color(0xFFC9F5C5)
            : theme.primaryContainer,
        onPrimaryContainer: _scheme == null
            ? const Color(0xFF002109)
            : theme.onPrimaryContainer,
        secondary: _scheme == null ? const Color(0xFF007B55) : theme.secondary,
        surface: const Color(0xFFF7FBF6),
        onSurface: const Color(0xFF172018),
        surfaceDim: const Color(0xFFE0E9DF),
        surfaceBright: Colors.white,
        surfaceContainerLowest: Colors.white,
        surfaceContainerLow: const Color(0xFFF7FBF6),
        surfaceContainer: const Color(0xFFF0F6EF),
        surfaceContainerHigh: const Color(0xFFE8F0E7),
        surfaceContainerHighest: const Color(0xFFDFE9DE),
        outline: const Color(0xFF737F73),
        outlineVariant: const Color(0xFFD0DCCF),
      );
    }

    if (configNotifier.value.pitchBlack && isDark) {
      theme = theme.copyWith(
        surface: Colors.black,
        surfaceDim: Colors.black,
        surfaceBright: Colors.black,
        surfaceContainerLowest: Colors.black,
        surfaceContainerLow: Colors.black,
        surfaceContainer: Colors.black,
        surfaceContainerHigh: Colors.black,
        surfaceContainerHighest: Colors.black,
      );
    }

    final radius = BorderRadius.circular(16);

    return ThemeData(
      useMaterial3: true,
      colorScheme: theme,
      brightness: brightness,
      fontFamily: 'WantedSansStd',
      scaffoldBackgroundColor: theme.surface,

      appBarTheme: AppBarTheme(
        backgroundColor: theme.surface,
        foregroundColor: theme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: systemOverlayStyle(theme),
        titleTextStyle: TextStyle(
          color: theme.onSurface,
          fontFamily: 'WantedSansStd',
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),

      cardTheme: CardThemeData(
        margin: const EdgeInsets.all(8),
        color: theme.surfaceContainerLow,
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: theme.outlineVariant.withAlpha(100)),
        ),
      ),

      listTileTheme: ListTileThemeData(
        iconColor: theme.onSurfaceVariant,
        textColor: theme.onSurface,
        shape: RoundedRectangleBorder(borderRadius: radius),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
      ),

      dividerTheme: DividerThemeData(
        color: theme.outlineVariant.withAlpha(150),
        thickness: 1,
        space: 1,
      ),

      navigationBarTheme: NavigationBarThemeData(
        height: 76,
        backgroundColor: theme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: theme.primary.withAlpha(35),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? theme.primary : theme.onSurfaceVariant,
            size: 23,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
            color: selected ? theme.primary : theme.onSurfaceVariant,
          );
        }),
      ),

      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: theme.surface,
        indicatorColor: theme.primary.withAlpha(35),
        selectedIconTheme: IconThemeData(color: theme.primary, size: 24),
        unselectedIconTheme: IconThemeData(
          color: theme.onSurfaceVariant,
          size: 23,
        ),
        selectedLabelTextStyle: TextStyle(
          color: theme.primary,
          fontWeight: FontWeight.w800,
        ),
        unselectedLabelTextStyle: TextStyle(
          color: theme.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: theme.surfaceContainerHigh,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: theme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: theme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: theme.primary, width: 1.8),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 46),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: BorderSide(color: theme.outlineVariant),
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: theme.surfaceContainerHighest,
        contentTextStyle: TextStyle(color: theme.onSurface),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),

      sliderTheme: const SliderThemeData(
        thumbShape: LineThumbShape(),
        trackHeight: 6,
      ),

      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          for (final platform in TargetPlatform.values)
            platform: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  SystemUiOverlayStyle systemOverlayStyle(ColorScheme theme) {
    final iconBrightness = theme.brightness == Brightness.dark
        ? Brightness.light
        : Brightness.dark;

    return SystemUiOverlayStyle(
      statusBarIconBrightness: iconBrightness,
      statusBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: iconBrightness,
      systemNavigationBarColor: theme.surfaceContainer,
      systemNavigationBarDividerColor: theme.surfaceContainer,
    );
  }

  static ScrollBehavior get scrollBehavior {
    return const MaterialScrollBehavior().copyWith(
      physics: const BouncingScrollPhysics(),
      dragDevices: PointerDeviceKind.values.toSet(),
    );
  }

  static bool get isDesktop {
    return Platform.isLinux || Platform.isWindows || Platform.isMacOS;
  }

  ColorScheme _properDynamicColors(ColorScheme scheme, Brightness brightness) {
    final base = ColorScheme.fromSeed(
      seedColor: scheme.primary,
      brightness: brightness,
    );
    final additionalColours = _extractAdditionalColours(base);
    return _insertAdditionalColours(base, additionalColours).harmonized();
  }

  List<Color> _extractAdditionalColours(ColorScheme scheme) => [
    scheme.surface,
    scheme.surfaceDim,
    scheme.surfaceBright,
    scheme.surfaceContainerLowest,
    scheme.surfaceContainerLow,
    scheme.surfaceContainer,
    scheme.surfaceContainerHigh,
    scheme.surfaceContainerHighest,
  ];

  ColorScheme _insertAdditionalColours(
    ColorScheme scheme,
    List<Color> colours,
  ) => scheme.copyWith(
    surface: colours[0],
    surfaceDim: colours[1],
    surfaceBright: colours[2],
    surfaceContainerLowest: colours[3],
    surfaceContainerLow: colours[4],
    surfaceContainer: colours[5],
    surfaceContainerHigh: colours[6],
    surfaceContainerHighest: colours[7],
  );

  static ThemeConfig get config => configNotifier.value;

  static void setConfig(ThemeConfig newConfig) {
    configNotifier.value = newConfig;
  }
}

class LineThumbShape extends SliderComponentShape {
  final Size thumbSize;

  const LineThumbShape({this.thumbSize = const Size(6, 36)});

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => thumbSize;

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final colorTween = ColorTween(
      begin: sliderTheme.disabledThumbColor,
      end: sliderTheme.thumbColor,
    );

    final paint = Paint()..color = colorTween.evaluate(enableAnimation)!;

    context.canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center,
          width: thumbSize.width,
          height: thumbSize.height,
        ),
        Radius.circular(thumbSize.width),
      ),
      paint,
    );
  }
}

class HorizontalScaleTransition extends MatrixTransition {
  const HorizontalScaleTransition({
    super.key,
    required Animation<double> scale,
    super.alignment = Alignment.center,
    super.filterQuality,
    super.child,
  }) : super(animation: scale, onTransform: _handleScaleMatrix);

  Animation<double> get scale => animation;

  static Matrix4 _handleScaleMatrix(double value) =>
      Matrix4.diagonal3Values(1.0, value, 1.0);
}
