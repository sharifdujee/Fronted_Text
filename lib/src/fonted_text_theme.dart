import 'package:flutter/widgets.dart';

/// App-wide defaults for every [FontedText] below a [FontedTextTheme].
///
/// ```dart
/// FontedTextTheme(
///   data: const FontedTextThemeData(fontFamily: 'Fraunces'),
///   child: MaterialApp(...),
/// )
/// ```
@immutable
class FontedTextThemeData {
  /// Creates default settings for [FontedText].
  const FontedTextThemeData({
    this.fontFamily,
    this.useGoogleFonts = true,
    this.style,
    this.color,
    this.fontWeight,
  });

  /// Default font family, e.g. `'Fraunces'` or `'Poppins'`.
  ///
  /// With [useGoogleFonts] true it is loaded through `google_fonts`; a name
  /// that is not a Google font falls back to an asset font of that name.
  final String? fontFamily;

  /// Load [fontFamily] (and per-widget families) through `google_fonts`.
  /// Set to false when you bundle the fonts as assets in your app.
  final bool useGoogleFonts;

  /// Base style merged under every [FontedText].
  final TextStyle? style;

  /// Default text colour.
  final Color? color;

  /// Default font weight.
  final FontWeight? fontWeight;

  /// Returns a copy with the given fields replaced.
  FontedTextThemeData copyWith({
    String? fontFamily,
    bool? useGoogleFonts,
    TextStyle? style,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return FontedTextThemeData(
      fontFamily: fontFamily ?? this.fontFamily,
      useGoogleFonts: useGoogleFonts ?? this.useGoogleFonts,
      style: style ?? this.style,
      color: color ?? this.color,
      fontWeight: fontWeight ?? this.fontWeight,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is FontedTextThemeData &&
      other.fontFamily == fontFamily &&
      other.useGoogleFonts == useGoogleFonts &&
      other.style == style &&
      other.color == color &&
      other.fontWeight == fontWeight;

  @override
  int get hashCode =>
      Object.hash(fontFamily, useGoogleFonts, style, color, fontWeight);
}

/// Provides [FontedTextThemeData] to all [FontedText] widgets below it.
class FontedTextTheme extends InheritedWidget {
  /// Creates a theme scope for [FontedText].
  const FontedTextTheme({
    super.key,
    required this.data,
    required super.child,
  });

  /// The defaults applied below this widget.
  final FontedTextThemeData data;

  /// The nearest [FontedTextThemeData], or an empty default when there is
  /// no [FontedTextTheme] above [context].
  static FontedTextThemeData of(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<FontedTextTheme>()
            ?.data ??
        const FontedTextThemeData();
  }

  @override
  bool updateShouldNotify(FontedTextTheme oldWidget) => data != oldWidget.data;
}
