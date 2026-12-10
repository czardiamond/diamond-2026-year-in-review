import 'package:material_ui/material_ui.dart';

import '../theme/wrapped_theme.dart';

/// Top story segmented progress bars + chapter index, matching Wrapped story UI.
class TopStoryProgress extends StatelessWidget {
  const TopStoryProgress({
    super.key,
    required this.total,
    required this.currentIndex,
    required this.accent,
    required this.onSelect,
  });

  final int total;
  final int currentIndex;
  final ChapterAccent accent;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final activeColor = WrappedColors.accentColor(accent);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: List.generate(total, (index) {
            final isCompleted = index < currentIndex;
            final isCurrent = index == currentIndex;
            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onSelect(index),
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index == total - 1 ? 0 : 4,
                    top: 8,
                    bottom: 8,
                  ),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOutCubic,
                    height: isCurrent ? 3.5 : 2.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: isCurrent
                          ? activeColor
                          : isCompleted
                              ? Colors.white.withValues(alpha: 0.65)
                              : Colors.white.withValues(alpha: 0.18),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'DIAMOND ANYANWU',
              style: WrappedText.pillLabel(
                color: WrappedColors.textMuted,
              ),
            ),
            Text(
              '${(currentIndex + 1).toString().padLeft(2, '0')} / '
              '${total.toString().padLeft(2, '0')}',
              style: WrappedText.pillLabel(
                color: WrappedColors.accentReadable(accent),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Interactive vertical progress dots along the right edge of the viewport.
class VerticalProgressDots extends StatelessWidget {
  const VerticalProgressDots({
    super.key,
    required this.total,
    required this.currentIndex,
    required this.accent,
    required this.onSelect,
  });

  final int total;
  final int currentIndex;
  final ChapterAccent accent;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final activeColor = WrappedColors.accentColor(accent);

    return Semantics(
      label: 'Section progress indicator',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(total, (index) {
          final isCurrent = index == currentIndex;
          return Tooltip(
            message: 'Section ${index + 1}',
            child: InkWell(
              onTap: () => onSelect(index),
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 8,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  width: 6,
                  height: isCurrent ? 22 : 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: isCurrent
                        ? activeColor
                        : Colors.white.withValues(alpha: 0.24),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
