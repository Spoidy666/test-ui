import 'package:flutter/material.dart';

class FeatureCard extends StatefulWidget {
  final IconData icon;
  final IconData backgroundIcon;
  final String title;
  final String description;
  final String actionLabel;
  final VoidCallback? onAction;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.backgroundIcon,
    required this.title,
    required this.description,
    required this.actionLabel,
    this.onAction,
  });

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onAction?.call();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 130),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: _pressed ? cs.surfaceContainerHighest : cs.surfaceContainer,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _pressed
                ? cs.primary.withOpacity(0.4)
                : cs.outline.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            // Background icon
            Positioned(
              right: -20,
              bottom: -20,
              child: Icon(
                widget.backgroundIcon,
                size: 110,
                color: cs.onSurface.withOpacity(0.05),
              ),
            ),

            // Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon box
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: cs.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: cs.primary.withOpacity(0.25),
                      width: 1,
                    ),
                  ),
                  child: Icon(widget.icon, size: 20, color: cs.primary),
                ),
                const SizedBox(height: 18),

                // Title
                Text(
                  widget.title,
                  style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),

                // Description
                Text(
                  widget.description,
                  style: tt.bodyMedium?.copyWith(
                    color: cs.onSurface.withOpacity(0.6),
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 18),

                // Action row
                Row(
                  children: [
                    Text(
                      widget.actionLabel,
                      style: tt.labelLarge?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Icon(Icons.arrow_forward, size: 14, color: cs.primary),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
