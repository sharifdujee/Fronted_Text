import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fonted_text/fonted_text.dart';
import 'package:google_fonts/google_fonts.dart';

Widget _wrap(Widget child, {FontedTextThemeData? theme}) {
  final app = MaterialApp(home: Scaffold(body: child));
  return theme == null ? app : FontedTextTheme(data: theme, child: app);
}

TextStyle _styleOf(WidgetTester tester) =>
    tester.widget<Text>(find.byType(Text).first).style!;

void main() {
  setUpAll(() {
    // Tests run offline: never try to download fonts.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('renders the text', (tester) async {
    await tester.pumpWidget(_wrap(const FontedText('Hello')));
    expect(find.text('Hello'), findsOneWidget);
  });

  testWidgets('individual properties win over style', (tester) async {
    await tester.pumpWidget(_wrap(const FontedText(
      'Hi',
      style: TextStyle(fontSize: 10, color: Colors.red),
      fontSize: 20,
    )));

    final style = _styleOf(tester);
    expect(style.fontSize, 20);
    expect(style.color, Colors.red);
  });

  testWidgets('theme defaults apply, widget values override', (tester) async {
    await tester.pumpWidget(_wrap(
      const Column(
        children: [
          FontedText('A'),
          FontedText('B', color: Colors.green),
        ],
      ),
      theme: const FontedTextThemeData(
        color: Colors.blue,
        fontWeight: FontWeight.w700,
        useGoogleFonts: false,
      ),
    ));

    final a = tester.widget<Text>(find.text('A')).style!;
    final b = tester.widget<Text>(find.text('B')).style!;
    expect(a.color, Colors.blue);
    expect(a.fontWeight, FontWeight.w700);
    expect(b.color, Colors.green);
  });

  testWidgets('asset font family is used when Google Fonts is off',
      (tester) async {
    await tester.pumpWidget(_wrap(
      const FontedText('X', fontFamily: 'MyAssetFont'),
      theme: const FontedTextThemeData(useGoogleFonts: false),
    ));
    expect(_styleOf(tester).fontFamily, 'MyAssetFont');
  });

  test('unknown Google font falls back to the family name', () {
    final style = FontedText.applyFontFamily(
      const TextStyle(),
      'DefinitelyNotAGoogleFont123',
      useGoogleFonts: true,
    );
    expect(style.fontFamily, 'DefinitelyNotAGoogleFont123');
  });

  testWidgets('variant reads size from the app TextTheme', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(
        textTheme: const TextTheme(titleMedium: TextStyle(fontSize: 21)),
      ),
      home: const Scaffold(
        body: FontedText('T', variant: FontedTextVariant.title),
      ),
    ));
    expect(_styleOf(tester).fontSize, 21);
  });

  testWidgets('selectable renders SelectableText', (tester) async {
    await tester.pumpWidget(_wrap(const FontedText('Copy me', selectable: true)));
    expect(find.byType(SelectableText), findsOneWidget);
  });

  testWidgets('gradient wraps the text in a ShaderMask', (tester) async {
    await tester.pumpWidget(_wrap(const FontedText(
      'G',
      gradient: LinearGradient(colors: [Colors.red, Colors.blue]),
    )));
    expect(find.byType(ShaderMask), findsOneWidget);
  });
}
