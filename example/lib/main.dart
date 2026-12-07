import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';
import 'package:fonted_text/fonted_text.dart';

void main() {
  runApp(
    // One place to set the font for the whole app.
    const FontedTextTheme(
      data: FontedTextThemeData(
        fontFamily: 'Fraunces',
        color: Color(0xFF1B2A3A),
      ),
      child: ExampleApp(),
    ),
  );
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'fonted_text example',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0B5ED7)),
      home: const ExamplePage(),
    );
  }
}

class ExamplePage extends StatelessWidget {
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const FontedText('fonted_text')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const FontedText('Display', variant: FontedTextVariant.display),
          const FontedText('Headline', variant: FontedTextVariant.headline),
          const FontedText('Title', variant: FontedTextVariant.title),
          const FontedText(
            'Body text uses the theme font (Fraunces) and colour.',
            variant: FontedTextVariant.body,
          ),
          const FontedText('Caption', variant: FontedTextVariant.caption),
          const Divider(height: 32),

          // Override the font for one widget.
          const FontedText(
            'This line uses Poppins',
            fontFamily: 'Poppins',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 12),

          // Gradient text.
          const FontedText(
            'Gradient headline',
            fontSize: 28,
            fontWeight: FontWeight.w800,
            gradient: LinearGradient(
              colors: [Color(0xFF0B5ED7), Color(0xFF00C2FF)],
            ),
          ),
          const SizedBox(height: 12),

          // Numbers that line up (prices, tables).
          const FontedText(
            'BDT 68,698.00\nBDT 1,111.11',
            fontSize: 18,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
          const SizedBox(height: 12),

          // Selectable text.
          const FontedText(
            'Tracking ID: 11179661992180180LS1N2 (long-press to copy)',
            selectable: true,
          ),
          const SizedBox(height: 12),

          // Ellipsis.
          const FontedText(
            'A very long line that will be cut off with an ellipsis after '
            'one line so it never breaks the layout of a card.',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
