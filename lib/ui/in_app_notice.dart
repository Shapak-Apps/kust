import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:kust/ui/tokens.dart';

/// A banner at the top of the app: a challenge, a message, a friend.
class InAppNotice {
  const InAppNotice({required this.title, this.body, this.onTap});

  final String title;
  final String? body;
  final VoidCallback? onTap;
}

/// The banner on screen, if any. Set it with [showInAppNotice].
final ValueNotifier<InAppNotice?> inAppNotice = ValueNotifier(null);

void showInAppNotice(InAppNotice notice) {
  HapticFeedback.mediumImpact();
  inAppNotice.value = notice;
}

/// Shows [inAppNotice] over every page, sheet and dialog (a snackbar hides
/// under them): it slides down, stays a few seconds, and goes on a tap or
/// a swipe up.
class InAppNoticeHost extends StatefulWidget {
  const InAppNoticeHost({super.key, required this.child});

  final Widget child;

  @override
  State<InAppNoticeHost> createState() => _InAppNoticeHostState();
}

class _InAppNoticeHostState extends State<InAppNoticeHost> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    inAppNotice.addListener(_onNotice);
  }

  @override
  void dispose() {
    inAppNotice.removeListener(_onNotice);
    _timer?.cancel();
    super.dispose();
  }

  void _onNotice() {
    _timer?.cancel();
    if (inAppNotice.value != null) {
      _timer = Timer(const Duration(seconds: 5), _hide);
    }
    if (mounted) setState(() {});
  }

  void _hide() => inAppNotice.value = null;

  @override
  Widget build(BuildContext context) {
    final notice = inAppNotice.value;
    final k = context.k;
    return Stack(
      children: [
        widget.child,
        Positioned(
          left: 12,
          right: 12,
          top: MediaQuery.paddingOf(context).top + 8,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            switchInCurve: Curves.easeOutBack,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, a) => SlideTransition(
              position: Tween(
                begin: const Offset(0, -1.4),
                end: Offset.zero,
              ).animate(a),
              child: FadeTransition(opacity: a, child: child),
            ),
            child: notice == null
                ? const SizedBox.shrink()
                : Dismissible(
                    key: ObjectKey(notice),
                    direction: DismissDirection.up,
                    onDismissed: (_) => _hide(),
                    child: Material(
                      type: MaterialType.transparency,
                      child: GestureDetector(
                        onTap: () {
                          _hide();
                          notice.onTap?.call();
                        },
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                          decoration: squircle(
                            16,
                            color: k.ink,
                            shadows: const [
                              BoxShadow(
                                color: Color(0x33000000),
                                blurRadius: 16,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                notice.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: k.body.copyWith(
                                  color: k.bg,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              if (notice.body != null)
                                Text(
                                  notice.body!,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: k.caption.copyWith(
                                    color: k.bg.withValues(alpha: 0.8),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
