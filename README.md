# fonted_text

A drop-in replacement for Flutter's `Text` widget that gives every text in your
app the same font without repeating it everywhere.

- **Any Google Font by name**, such as `'Fraunces'` or `'Poppins'`, through [google_fonts](https://pub.dev/packages/google_fonts). A name that isn't a Google font is used as an **asset font** family instead.
- **App-wide defaults** with `FontedTextTheme`: set the font, colour and weight once.
- **Theme-based presets**: `display`, `headline`, `title`, `body`, `label` and `caption`, all read from your Material `TextTheme`.
- **Every common property** of `Text` and `TextStyle`, including `shadows`, `fontFeatures`, `textScaler`, `strutStyle` and `semanticsLabel`.
- **Gradient text** and **selectable text** with one parameter each.

## Install

```yaml
dependencies:
  fonted_text: ^1.0.0
```

## Quick start

```dart
import 'package:fonted_text/fonted_text.dart';

FontedText(
  'Hello traveller',
  fontSize: 18,
  fontWeight: FontWeight.w700,
)
```

## Set the font once for the whole app

```dart
void main() {
  runApp(
    const FontedTextTheme(
      data: FontedTextThemeData(
        fontFamily: 'Fraunces',
        color: Color(0xFF1B2A3A),
      ),
      child: MyApp(),
    ),
  );
}
```

Every `FontedText` below it now uses Fraunces. You can still override it on a
single widget:

```dart
FontedText('Price', fontFamily: 'Poppins')
```

## Presets from your theme

```dart
FontedText('Booking Overview', variant: FontedTextVariant.headline)
FontedText('Air India · Economy', variant: FontedTextVariant.title)
FontedText('Non-refundable', variant: FontedTextVariant.caption)
```

| Variant | Uses |
|---|---|
| `display` | `textTheme.displaySmall` |
| `headline` | `textTheme.headlineSmall` |
| `title` | `textTheme.titleMedium` |
| `body` | `textTheme.bodyMedium` |
| `label` | `textTheme.labelLarge` |
| `caption` | `textTheme.bodySmall` |

## Gradient and selectable text

```dart
FontedText(
  'Summer deals',
  fontSize: 28,
  fontWeight: FontWeight.w800,
  gradient: LinearGradient(colors: [Colors.blue, Colors.cyan]),
)

FontedText('PNR: BG7JED', selectable: true)
```

## Numbers that line up

```dart
FontedText(
  'BDT 68,698.00',
  fontFeatures: [FontFeature.tabularFigures()],
)
```

## Using fonts bundled as assets

Declare the font in your app's `pubspec.yaml` as usual, then turn off
Google Fonts loading:

```dart
FontedTextTheme(
  data: const FontedTextThemeData(
    fontFamily: 'MyBrandFont',
    useGoogleFonts: false,
  ),
  child: MyApp(),
)
```

## Style order

Later entries win:

1. `DefaultTextStyle`
2. `variant`
3. `FontedTextTheme` (`style`, then `color` and `fontWeight`)
4. the widget's `style`
5. the widget's individual properties (`fontSize`, `color`, and so on)

## Migrating from a custom `CustomText` widget

If your app already has `CustomText(text: ...)` everywhere, keep that widget
and make it a thin wrapper, so no call sites change:

```dart
class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.text, this.fontSize, this.fontWeight, this.color});
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;

  @override
  Widget build(BuildContext context) => FontedText(
        text,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      );
}
```

## Offline and release builds

`google_fonts` downloads fonts at runtime by default. To ship fonts inside
the app, which works offline and avoids the first-load delay, see
[bundling fonts with google_fonts](https://pub.dev/packages/google_fonts#bundling-fonts-when-releasing).
In tests, set `GoogleFonts.config.allowRuntimeFetching = false`.

## License

MIT
# Fronted_Text
