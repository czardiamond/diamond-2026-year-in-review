import 'package:material_ui/material_ui.dart';

/// Accent palette alternating between Electric Lime and Vibrant Violet.
enum ChapterAccent { lime, violet }

/// Design tokens matching the Electric Editorial Stitch design system.
abstract final class WrappedColors {
  static const Color canvasBase = Color(0xFF0B0B12);
  static const Color canvasMid = Color(0xFF141224);
  static const Color cardSurface = Color(0xFF18162B);
  static const Color cardSurfaceElevated = Color(0xFF1F1D35);

  static const Color lime = Color(0xFFC8FF2E);
  static const Color limeMuted = Color(0xFFA5D700);
  static const Color violet = Color(0xFF8B5CF6);
  static const Color violetSoft = Color(0xFFD0BCFF);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB4B4C4);
  static const Color textMuted = Color(0xFF7D7D92);

  static const Color borderSubtle = Color(0x1FFFFFFF);
  static const Color borderLime = Color(0x66C8FF2E);
  static const Color borderViolet = Color(0x668B5CF6);

  static Color accentColor(ChapterAccent accent) =>
      accent == ChapterAccent.lime ? lime : violet;

  static Color accentReadable(ChapterAccent accent) =>
      accent == ChapterAccent.lime ? lime : violetSoft;

  static Color accentBorder(ChapterAccent accent) =>
      accent == ChapterAccent.lime ? borderLime : borderViolet;
}

/// Typography helpers using Space Grotesk for display numbers/headlines
/// and Outfit for body copy and labels.
abstract final class WrappedText {
  static const String displayFont = 'Space Grotesk';
  static const String bodyFont = 'Outfit';

  static TextStyle megaNumber(Color color) => TextStyle(
        fontFamily: displayFont,
        fontSize: 88,
        fontWeight: FontWeight.w700,
        height: 0.95,
        letterSpacing: -3.2,
        color: color,
      );

  static TextStyle heroTitle({Color color = WrappedColors.textPrimary}) =>
      TextStyle(
        fontFamily: displayFont,
        fontSize: 52,
        fontWeight: FontWeight.w700,
        height: 1.0,
        letterSpacing: -1.8,
        color: color,
      );

  static TextStyle chapterTitle({Color color = WrappedColors.textPrimary}) =>
      TextStyle(
        fontFamily: displayFont,
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.08,
        letterSpacing: -1.1,
        color: color,
      );

  static TextStyle statement({Color color = WrappedColors.textPrimary}) =>
      TextStyle(
        fontFamily: bodyFont,
        fontSize: 20,
        fontWeight: FontWeight.w500,
        height: 1.4,
        letterSpacing: -0.2,
        color: color,
      );

  static TextStyle body({Color color = WrappedColors.textSecondary}) =>
      TextStyle(
        fontFamily: bodyFont,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      );

  static TextStyle pillLabel({Color color = WrappedColors.textPrimary}) =>
      TextStyle(
        fontFamily: bodyFont,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 1.4,
        color: color,
      );

  static TextStyle buttonLabel({Color color = WrappedColors.canvasBase}) =>
      TextStyle(
        fontFamily: bodyFont,
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.2,
        color: color,
      );
}
