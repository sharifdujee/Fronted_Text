import 'package:flutter/material.dart';

/// Preset text roles. Each one reads its size and weight from the app's
/// [ThemeData.textTheme], so FontedText follows your Material theme.
enum FontedTextVariant {
  /// Large hero text. Uses [TextTheme.displaySmall].
  display,

  /// Page or section headline. Uses [TextTheme.headlineSmall].
  headline,

  /// Card or list title. Uses [TextTheme.titleMedium].
  title,

  /// Regular paragraph text. Uses [TextTheme.bodyMedium].
  body,

  /// Buttons, chips and tabs. Uses [TextTheme.labelLarge].
  label,

  /// Small helper text. Uses [TextTheme.bodySmall].
  caption;

  /// The matching style from [textTheme], or null if the theme has none.
  TextStyle? styleFrom(TextTheme textTheme) {
    switch (this) {
      case FontedTextVariant.display:
        return textTheme.displaySmall;
      case FontedTextVariant.headline:
        return textTheme.headlineSmall;
      case FontedTextVariant.title:
        return textTheme.titleMedium;
      case FontedTextVariant.body:
        return textTheme.bodyMedium;
      case FontedTextVariant.label:
        return textTheme.labelLarge;
      case FontedTextVariant.caption:
        return textTheme.bodySmall;
    }
  }
}
