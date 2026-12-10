import 'package:material_ui/material_ui.dart';

import '../theme/wrapped_theme.dart';

/// Compact bordered chapter/period pill tag.
class ChapterPill extends StatelessWidget {
  const ChapterPill({
    super.key,
    required this.label,
    required this.accent,
  });

  final String label;
  final ChapterAccent accent;

  @override
  Widget build(BuildContext context) {
    final accentColor = WrappedColors.accentReadable(accent);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: WrappedColors.accentColor(accent).withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: WrappedColors.accentBorder(accent),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: WrappedText.pillLabel(color: accentColor),
      ),
    );
  }
}

/// Tonal dark card with crisp 1px border and generous internal spacing.
class EditorialCard extends StatelessWidget {
  const EditorialCard({
    super.key,
    required this.child,
    this.borderColor = WrappedColors.borderSubtle,
    this.backgroundColor = WrappedColors.cardSurface,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final Color borderColor;
  final Color backgroundColor;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: child,
    );
  }
}

/// Tactile pill action button with minimum 48px touch target.
class TactilePillButton extends StatefulWidget {
  const TactilePillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.isPrimary = true,
    this.accent = ChapterAccent.lime,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final bool isPrimary;
  final ChapterAccent accent;
  final IconData? icon;

  @override
  State<TactilePillButton> createState() => _TactilePillButtonState();
}

class _TactilePillButtonState extends State<TactilePillButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final accentFill = WrappedColors.accentColor(widget.accent);
    final bgColor =
        widget.isPrimary ? accentFill : Colors.white.withValues(alpha: 0.05);
    final fgColor = widget.isPrimary
        ? WrappedColors.canvasBase
        : WrappedColors.textPrimary;
    final borderColor = widget.isPrimary
        ? accentFill
        : Colors.white.withValues(alpha: 0.22);

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: borderColor, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    widget.label,
                    style: WrappedText.buttonLabel(color: fgColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (widget.icon != null) ...[
                  const SizedBox(width: 8),
                  Icon(widget.icon, size: 18, color: fgColor),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Interactive tap-to-reveal badge card for the 70 certifications section.
class CertificationsBreakdownCard extends StatefulWidget {
  const CertificationsBreakdownCard({super.key});

  @override
  State<CertificationsBreakdownCard> createState() =>
      _CertificationsBreakdownCardState();
}

class _CertificationsBreakdownCardState
    extends State<CertificationsBreakdownCard> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: _revealed,
      label: _revealed
          ? 'Hide certification breakdown'
          : 'Tap badge card to reveal breakdown',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => setState(() => _revealed = !_revealed),
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _revealed
                  ? WrappedColors.cardSurfaceElevated.withValues(alpha: 0.94)
                  : WrappedColors.cardSurface.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _revealed
                    ? WrappedColors.lime.withValues(alpha: 0.55)
                    : WrappedColors.violet.withValues(alpha: 0.45),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: (_revealed
                                ? WrappedColors.lime
                                : WrappedColors.violet)
                            .withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _revealed
                              ? WrappedColors.borderLime
                              : WrappedColors.borderViolet,
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        _revealed
                            ? Icons.verified_rounded
                            : Icons.touch_app_rounded,
                        size: 18,
                        color: _revealed
                            ? WrappedColors.lime
                            : WrappedColors.violetSoft,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _revealed ? 'BADGE BREAKDOWN' : 'TAP TO REVEAL',
                            style: WrappedText.pillLabel(
                              color: _revealed
                                  ? WrappedColors.lime
                                  : WrappedColors.violetSoft,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _revealed
                                ? 'Tap card to collapse'
                                : 'Tap the badge card for breakdown',
                            style: WrappedText.body(
                              color: WrappedColors.textSecondary,
                            ).copyWith(fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: _revealed ? 0.5 : 0,
                      duration: const Duration(milliseconds: 260),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: _revealed
                            ? WrappedColors.lime
                            : WrappedColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: _revealed
                      ? Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Column(
                            children: const [
                              _BreakdownRow(
                                label: 'OpenAI Academy',
                                count: 9,
                                maxTotal: 70,
                                color: WrappedColors.lime,
                              ),
                              SizedBox(height: 12),
                              _BreakdownRow(
                                label: 'Claude Academy',
                                count: 18,
                                maxTotal: 70,
                                color: WrappedColors.violetSoft,
                              ),
                              SizedBox(height: 12),
                              Divider(
                                height: 1,
                                thickness: 1,
                                color: WrappedColors.borderSubtle,
                              ),
                              SizedBox(height: 12),
                              _BreakdownRow(
                                label: 'Total certifications & badges',
                                count: 70,
                                maxTotal: 70,
                                color: WrappedColors.lime,
                                isTotal: true,
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: const [
                              _IssuerChip(label: 'Google'),
                              _IssuerChip(label: 'OpenAI Academy'),
                              _IssuerChip(label: 'Claude Academy'),
                              _IssuerChip(label: 'HubSpot'),
                              _IssuerChip(label: 'IBM'),
                              _IssuerChip(label: 'PMI'),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IssuerChip extends StatelessWidget {
  const _IssuerChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: WrappedColors.borderSubtle, width: 1),
      ),
      child: Text(
        label,
        style: WrappedText.body(color: WrappedColors.textPrimary)
            .copyWith(fontSize: 13, fontWeight: FontWeight.w500),
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.label,
    required this.count,
    required this.maxTotal,
    required this.color,
    this.isTotal = false,
  });

  final String label;
  final int count;
  final int maxTotal;
  final Color color;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final ratio = (count / maxTotal).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                label,
                style: WrappedText.body(
                  color: isTotal
                      ? WrappedColors.textPrimary
                      : WrappedColors.textSecondary,
                ).copyWith(
                  fontSize: 15,
                  fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              isTotal ? '$count total' : '$count',
              style: TextStyle(
                fontFamily: WrappedText.displayFont,
                fontSize: isTotal ? 20 : 18,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 6,
            child: Stack(
              children: [
                Container(color: Colors.white.withValues(alpha: 0.08)),
                FractionallySizedBox(
                  widthFactor: ratio,
                  child: Container(color: color),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Interactive tap-to-reveal closing card for 2027.
class Closing2027Card extends StatefulWidget {
  const Closing2027Card({super.key});

  @override
  State<Closing2027Card> createState() => _Closing2027CardState();
}

class _Closing2027CardState extends State<Closing2027Card> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: _revealed,
      label: _revealed
          ? '2027 closing message revealed'
          : 'Tap to reveal 2027 message',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => setState(() => _revealed = !_revealed),
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: _revealed
                  ? WrappedColors.cardSurfaceElevated.withValues(alpha: 0.94)
                  : WrappedColors.cardSurface.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _revealed
                    ? WrappedColors.lime.withValues(alpha: 0.65)
                    : WrappedColors.borderLime,
                width: 1,
              ),
            ),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 240),
                child: _revealed
                    ? Column(
                        key: const ValueKey('revealed'),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                '2027 INTENT',
                                style: WrappedText.pillLabel(
                                  color: WrappedColors.lime,
                                ),
                              ),
                              const Spacer(),
                              const Icon(
                                Icons.auto_awesome_rounded,
                                size: 16,
                                color: WrappedColors.lime,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '2027 — build in public, ship premium, keep going.',
                            style: WrappedText.chapterTitle(
                              color: WrappedColors.textPrimary,
                            ).copyWith(fontSize: 24, height: 1.2),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Thanks for scrolling.',
                            style: WrappedText.statement(
                              color: WrappedColors.lime,
                            ).copyWith(fontSize: 17),
                          ),
                        ],
                      )
                    : Row(
                        key: const ValueKey('collapsed'),
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: WrappedColors.lime.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: WrappedColors.borderLime,
                                width: 1,
                              ),
                            ),
                            child: const Icon(
                              Icons.touch_app_rounded,
                              color: WrappedColors.lime,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'TAP TO REVEAL 2027',
                                  style: WrappedText.pillLabel(
                                    color: WrappedColors.lime,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Unlock what comes next.',
                                  style: WrappedText.statement(
                                    color: WrappedColors.textPrimary,
                                  ).copyWith(fontSize: 17),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
