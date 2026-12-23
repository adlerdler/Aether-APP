import 'dart:ui';

import 'package:material_ui/material_ui.dart';

enum AetherNavSection { capture, home, notes, profile }

class AetherBottomNav extends StatelessWidget {
  const AetherBottomNav({
    super.key,
    required this.active,
    required this.captureProminent,
    required this.onHome,
    required this.onNotes,
    required this.onProfile,
    required this.onCapture,
  });

  final AetherNavSection active;
  final bool captureProminent;
  final VoidCallback onHome;
  final VoidCallback onNotes;
  final VoidCallback onProfile;
  final VoidCallback onCapture;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(24, 0, 24, 12 + bottomInset),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 72,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xCC1A1C20),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x66000000),
                  blurRadius: 32,
                  offset: Offset(0, 16),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.mic_none_rounded,
                  active: captureProminent,
                  onTap: onCapture,
                  emphasize: captureProminent,
                ),
                _NavItem(
                  icon: Icons.layers_outlined,
                  active: active == AetherNavSection.home,
                  onTap: onHome,
                ),
                _NavItem(
                  icon: Icons.chat_bubble_outline_rounded,
                  active: active == AetherNavSection.notes,
                  onTap: onNotes,
                ),
                _NavItem(
                  icon: Icons.person_outline_rounded,
                  active: active == AetherNavSection.profile,
                  onTap: onProfile,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.active,
    required this.onTap,
    this.emphasize = false,
  });

  final IconData icon;
  final bool active;
  final VoidCallback onTap;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final elevated = emphasize;
    final selected = active && !emphasize;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: elevated ? 52 : 44,
            height: elevated ? 52 : 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: elevated
                  ? Colors.white
                  : selected
                      ? Colors.white.withValues(alpha: 0.16)
                      : Colors.transparent,
              boxShadow: elevated
                  ? [
                      BoxShadow(
                        color: Colors.white.withValues(alpha: 0.35),
                        blurRadius: 20,
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              icon,
              color: elevated
                  ? Colors.black87
                  : selected
                      ? Colors.white
                      : Colors.white54,
            ),
          ),
          if (active) ...[
            const SizedBox(height: 4),
            Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}