import 'package:flutter/material.dart';

enum StatCardType { number, status, version }

class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final StatCardType type;
  final bool isOperational;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.type = StatCardType.number,
    this.isOperational = true,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outline.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: tt.labelSmall?.copyWith(
                  color: cs.onSurface.withValues(alpha: 0.5),
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(icon, size: 16, color: cs.onSurface.withValues(alpha: 0.3)),
            ],
          ),
          const SizedBox(height: 12),
          _buildValue(context, cs, tt),
        ],
      ),
    );
  }

  Widget _buildValue(BuildContext context, ColorScheme cs, TextTheme tt) {
    switch (type) {
      case StatCardType.status:
        final color = isOperational ? cs.primary : cs.error;
        return Row(
          children: [
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.45),
                    blurRadius: 6,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              value,
              style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        );

      case StatCardType.version:
      case StatCardType.number:
      default:
        return Text(
          value,
          style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        );
    }
  }
}
