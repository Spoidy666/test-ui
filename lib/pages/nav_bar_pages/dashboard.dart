import 'package:flutter/material.dart';
import 'package:test_ui/widgets/Cards/performance_analytics_card.dart';
import 'package:test_ui/widgets/Cards/recent_registrations_card.dart';
import 'package:test_ui/widgets/Cards/ticket_split_card.dart';
import 'package:test_ui/widgets/Cards/upcoming_events_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: cs.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: cs.primary.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.confirmation_number_outlined,
                  size: 20,
                  color: cs.primary,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dashboard',
                    style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'THURSDAY, APR 2',
                    style: tt.labelSmall?.copyWith(
                      color: cs.onSurface.withOpacity(0.45),
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.7,
            children: const [
              DashboardMetricCard(
                label: 'CONFIRMED',
                value: '0',
                icon: Icons.people_outline_rounded,
                subLabel: '0 PENDING',
              ),
              DashboardMetricCard(
                label: "TODAY'S",
                value: '0',
                icon: Icons.access_time_rounded,
              ),
              DashboardMetricCard(
                label: 'TOTAL REVENUE',
                value: '₹0',
                icon: Icons.attach_money_rounded,
              ),
              DashboardMetricCard(
                label: 'AVG TICKET',
                value: '₹0',
                icon: Icons.show_chart_rounded,
              ),
            ],
          ),
          _ResponsiveRow(
            left: UpcomingEventsCard(onViewAll: () {}, onCreateEvent: () {}),
            right: const PerformanceAnalyticsCard(),
            leftFlex: 1,
            rightFlex: 2,
          ),
          const SizedBox(height: 16),
          _ResponsiveRow(
            left: RecentRegistrationsCard(onSeeAll: () {}),
            right: const TicketSplitCard(registrations: 0),
            leftFlex: 2,
            rightFlex: 1,
          ),
        ],
      ),
    );
  }
}

class _ResponsiveRow extends StatelessWidget {
  final Widget left;
  final Widget right;
  final int leftFlex;
  final int rightFlex;

  const _ResponsiveRow({
    required this.left,
    required this.right,
    this.leftFlex = 1,
    this.rightFlex = 1,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 600) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: leftFlex, child: left),
          const SizedBox(width: 12),
          Expanded(flex: rightFlex, child: right),
        ],
      );
    }
    return Column(children: [left, const SizedBox(height: 12), right]);
  }
}

class DashboardMetricCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final String? subLabel;

  const DashboardMetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.subLabel,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.outline.withOpacity(0.25), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: cs.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: cs.primary),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: tt.labelSmall?.copyWith(
                      color: cs.onSurface.withOpacity(0.5),
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ],
          ),
          if (subLabel != null) ...[
            const SizedBox(height: 6),
            Text(
              subLabel!,
              style: tt.labelSmall?.copyWith(
                color: cs.onSurface.withOpacity(0.35),
                letterSpacing: 0.5,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
