import 'package:flutter/material.dart';
import 'package:test_ui/widgets/Cards/feature_card.dart';
import 'package:test_ui/widgets/Cards/stat_card.dart';
import 'package:test_ui/widgets/hero_banner.dart';
import 'package:test_ui/widgets/quick_integration_section.dart';
import 'package:test_ui/widgets/section_header.dart';

class ApiPage extends StatelessWidget {
  const ApiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HeroBanner(),
          const SizedBox(height: 20),
          _StatsSection(),
          const SizedBox(height: 26),
          _FeatureCardsSection(),
          const SizedBox(height: 26),
          // const SectionHeader(
          //   icon: Icons.code_rounded,
          //   title: 'Quick Integration',
          // ),
          // const SizedBox(height: 14),
          // const QuickIntegrationSection(),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'ACTIVE KEYS',
                value: '0',
                icon: Icons.lock_outline_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                label: 'API STATUS',
                value: 'Operational',
                icon: Icons.wifi_rounded,
                type: StatCardType.status,
                isOperational: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        StatCard(
          label: 'CURRENT VERSION',
          value: 'v1.2.0',
          icon: Icons.memory_rounded,
          type: StatCardType.version,
        ),
      ],
    );
  }
}

class _FeatureCardsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FeatureCard(
          icon: Icons.lock_outline_rounded,
          backgroundIcon: Icons.lock_rounded,
          title: 'API Key Management',
          description:
              'Generate, revoke, and manage secure access tokens for your external applications with fine-grained control.',
          actionLabel: 'Manage Keys',
          ontap: () {},
        ),
        const SizedBox(height: 12),
        FeatureCard(
          icon: Icons.terminal_rounded,
          backgroundIcon: Icons.chevron_right_rounded,
          title: 'Interactive Playground',
          description:
              'Test endpoints safely and view live data responses in an interactive sandbox environment before deploying.',
          actionLabel: 'Launch Sandbox',
          ontap: () {},
        ),
      ],
    );
  }
}
