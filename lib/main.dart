import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/wrapped_story_page.dart';
import 'theme/wrapped_theme.dart';

void main() {
  runApp(const YearInReviewApp());
}

/// Root application for Diamond Anyanwu's 2026 Year in Review.
class YearInReviewApp extends StatelessWidget {
  const YearInReviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diamond Anyanwu — 2026 Year in Review',
      debugShowCheckedModeBanner: false,
      scrollBehavior: const _WrappedScrollBehavior(),
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: WrappedColors.canvasBase,
        colorScheme: const ColorScheme.light(
          primary: WrappedColors.lime,
          secondary: WrappedColors.violet,
          surface: WrappedColors.canvasMid,
        ),
        useMaterial3: true,
      ),
      home: const WrappedStoryPage(),
    );
  }
}

class _WrappedScrollBehavior extends MaterialScrollBehavior {
  const _WrappedScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}
