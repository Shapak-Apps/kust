import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:kust/features/puzzles/gol.dart';
import 'package:kust/ui/bold_icon.dart';
import 'package:kust/ui/pressable.dart';
import 'package:kust/ui/tokens.dart';
import 'package:kust/l10n/app_locale.dart';

/// The green felt title bar of the Puzzles and History tabs: a large cream
/// title on the carpet's felt green, with a faint line under it.
class FeltHeader extends StatelessWidget {
  const FeltHeader({super.key, required this.title, this.onBack, this.action});

  final String title;

  /// Shows a back arrow before the title when given.
  final VoidCallback? onBack;

  /// An icon button at the end, in cream: its icon, name and tap.
  final (IconData, String, VoidCallback)? action;

  /// The felt green, a shade darker in dark mode.
  static Color colorOf(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? LoomColors.feltDark
      : LoomColors.felt;

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: colorOf(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                // As tall as the home screen's top bar (5 + 44 + 5).
                padding: EdgeInsets.fromLTRB(
                  onBack == null ? 20 : 12,
                  5,
                  20,
                  5,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Row(
                    children: [
                      if (onBack != null) ...[
                        Semantics(
                          button: true,
                          label: context.t.back,
                          excludeSemantics: true,
                          child: Pressable(
                            onTap: onBack,
                            scale: 0.88,
                            // No taller than the title, so every felt header
                            // is the same height with or without it.
                            child: const SizedBox(
                              width: 36,
                              height: 30,
                              child: Center(
                                child: BoldIcon(
                                  Icons.arrow_back_rounded,
                                  size: 26,
                                  color: LoomColors.cream,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                      Expanded(
                        child: Semantics(
                          header: true,
                          // A long title shrinks to fit; a short one keeps
                          // its size.
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              title,
                              maxLines: 1,
                              style: k.display.copyWith(
                                fontSize: 22,
                                color: LoomColors.cream,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (action case (final icon, final name, final onTap))
                        Tooltip(
                          message: name,
                          excludeFromSemantics: true,
                          child: Semantics(
                            button: true,
                            label: name,
                            excludeSemantics: true,
                            child: Pressable(
                              onTap: onTap,
                              scale: 0.88,
                              child: SizedBox(
                                width: 40,
                                height: 30,
                                child: Center(
                                  child: BoldIcon(
                                    icon,
                                    size: 26,
                                    color: LoomColors.cream,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Container(height: 1, color: Colors.white.withValues(alpha: 0.08)),
          ],
        ),
      ),
    );
  }
}
