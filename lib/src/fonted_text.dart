import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'fonted_text_theme.dart';
import 'fonted_text_variant.dart';

/// A drop-in replacement for [Text] with:
///
/// * Google Fonts or asset fonts by name ([fontFamily]),
/// * app-wide defaults through [FontedTextTheme],
/// * theme-based presets ([variant]),
/// * gradient text ([gradient]),
/// * selectable text ([selectable]).
///
/// Style is resolved in this order, later entries winning:
/// [DefaultTextStyle] → [variant] → [FontedTextTheme] → [style] → the
/// individual properties ([fontSize], [color], …).
class FontedText extends StatelessWidget {
  /// Creates a styled text widget.
  const FontedText(
    this.data, {
    super.key,
    this.variant,
    this.style,
    this.fontFamily,
    this.useGoogleFonts,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.color,
    this.backgroundColor,
    this.letterSpacing,
    this.wordSpacing,
    this.height,
    this.decoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
    this.shadows,
    this.fontFeatures,
    this.textBaseline,
    this.locale,
    this.gradient,
    this.selectable = false,
    this.textAlign,
    this.textDirection,
    this.overflow,
    this.maxLines,
    this.softWrap,
    this.textScaler,
    this.strutStyle,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.semanticsLabel,
    this.selectionColor,
  });

  /// The text to display.
  final String data;

  /// Preset role (title, body, caption…) taken from the app's [TextTheme].
  final FontedTextVariant? variant;

  /// Base style for this widget, merged over the theme defaults.
  final TextStyle? style;

  /// Font family for this widget, overriding [FontedTextThemeData.fontFamily].
  final String? fontFamily;

  /// Load [fontFamily] through `google_fonts`. Defaults to the theme setting.
  final bool? useGoogleFonts;

  /// Font size in logical pixels.
  final double? fontSize;

  /// Font weight.
  final FontWeight? fontWeight;

  /// Normal or italic.
  final FontStyle? fontStyle;

  /// Text colour. Ignored while [gradient] is set.
  final Color? color;

  /// Background colour behind the glyphs.
  final Color? backgroundColor;

  /// Extra space between letters.
  final double? letterSpacing;

  /// Extra space between words.
  final double? wordSpacing;

  /// Line height as a multiple of [fontSize].
  final double? height;

  /// Underline, overline or line-through.
  final TextDecoration? decoration;

  /// Colour of [decoration].
  final Color? decorationColor;

  /// Solid, dashed, dotted, double or wavy [decoration].
  final TextDecorationStyle? decorationStyle;

  /// Thickness multiplier for [decoration].
  final double? decorationThickness;

  /// Text shadows.
  final List<Shadow>? shadows;

  /// OpenType features, e.g. `[FontFeature.tabularFigures()]` for numbers
  /// that line up in tables and prices.
  final List<ui.FontFeature>? fontFeatures;

  /// Baseline used to align this text.
  final TextBaseline? textBaseline;

  /// Locale used to pick locale-specific glyphs.
  final Locale? locale;

  /// Paints the text with a gradient instead of [color].
  final Gradient? gradient;

  /// Renders a [SelectableText] so users can copy the text.
  /// [overflow] and [softWrap] do not apply in this mode.
  final bool selectable;

  /// Horizontal alignment.
  final TextAlign? textAlign;

  /// Text direction.
  final TextDirection? textDirection;

  /// How visual overflow is handled.
  final TextOverflow? overflow;

  /// Maximum number of lines.
  final int? maxLines;

  /// Whether text breaks at soft line breaks.
  final bool? softWrap;

  /// Font scaling (accessibility text size).
  final TextScaler? textScaler;

  /// Strut style for consistent line heights.
  final StrutStyle? strutStyle;

  /// How the width of the text is measured.
  final TextWidthBasis? textWidthBasis;

  /// How [height] applies to the first and last lines.
  final TextHeightBehavior? textHeightBehavior;

  /// Alternative label for screen readers.
  final String? semanticsLabel;

  /// Selection highlight colour.
  final Color? selectionColor;

  /// The final [TextStyle] for [context], including the resolved font.
  ///
  /// Public so other widgets (or tests) can reuse the exact style.
  TextStyle resolveStyle(BuildContext context) {
    final theme = FontedTextTheme.of(context);

    var resolved = DefaultTextStyle.of(context).style;

    final variantStyle = variant?.styleFrom(Theme.of(context).textTheme);
    if (variantStyle != null) resolved = resolved.merge(variantStyle);

    if (theme.style != null) resolved = resolved.merge(theme.style);
    if (theme.color != null) resolved = resolved.copyWith(color: theme.color);
    if (theme.fontWeight != null) {
      resolved = resolved.copyWith(fontWeight: theme.fontWeight);
    }

    if (style != null) resolved = resolved.merge(style);

    resolved = resolved.copyWith(
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      color: color,
      backgroundColor: backgroundColor,
      letterSpacing: letterSpacing,
      wordSpacing: wordSpacing,
      height: height,
      decoration: decoration,
      decorationColor: decorationColor,
      decorationStyle: decorationStyle,
      decorationThickness: decorationThickness,
      shadows: shadows,
      fontFeatures: fontFeatures,
      textBaseline: textBaseline,
      locale: locale,
    );

    // A gradient is painted through a ShaderMask over solid white glyphs.
    if (gradient != null) resolved = resolved.copyWith(color: Colors.white);

    return applyFontFamily(
      resolved,
      fontFamily ?? theme.fontFamily,
      useGoogleFonts: useGoogleFonts ?? theme.useGoogleFonts,
    );
  }

  /// Applies [family] to [style].
  ///
  /// With [useGoogleFonts] the family is loaded through `google_fonts`; if
  /// that package does not know the name, it is used as an asset font family.
  static TextStyle applyFontFamily(
    TextStyle style,
    String? family, {
    required bool useGoogleFonts,
  }) {
    if (family == null || family.trim().isEmpty) return style;
    if (!useGoogleFonts) return style.copyWith(fontFamily: family);
    try {
      return GoogleFonts.getFont(family, textStyle: style);
    } catch (_) {
      // Not a Google font: treat it as a font bundled with the app.
      return style.copyWith(fontFamily: family);
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = resolveStyle(context);

    final Widget text = selectable
        ? SelectableText(
            data,
            style: effectiveStyle,
            strutStyle: strutStyle,
            textAlign: textAlign,
            textDirection: textDirection,
            textScaler: textScaler,
            maxLines: maxLines,
            textWidthBasis: textWidthBasis,
            textHeightBehavior: textHeightBehavior,
            semanticsLabel: semanticsLabel,
          )
        : Text(
            data,
            style: effectiveStyle,
            strutStyle: strutStyle,
            textAlign: textAlign,
            textDirection: textDirection,
            locale: locale,
            softWrap: softWrap,
            overflow: overflow,
            textScaler: textScaler,
            maxLines: maxLines,
            semanticsLabel: semanticsLabel,
            textWidthBasis: textWidthBasis,
            textHeightBehavior: textHeightBehavior,
            selectionColor: selectionColor,
          );

    if (gradient == null) return text;

    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient!.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: text,
    );
  }
}
