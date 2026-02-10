import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_body_widgets.dart';
import '../widgets/quick_links_section.dart';
import '../../state/dashboard_data_provider.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Trigger fetch on build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dashboardDataProvider.notifier).fetchDashboardData();
    });

    final dashboardData = ref.watch(dashboardDataProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: dashboardData.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Header + Stats Area
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      // Teal Background Header
                      const DashboardHeader(),

                      // Floating Stats Row
                      const Positioned(
                        bottom: -50,
                        left: 0,
                        right: 0,
                        child: DashboardStatsRow(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 60),

                  if (dashboardData.error != null)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Error: ${dashboardData.error}',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),

                  // Latest Updates
                  const LatestUpdatesSection(),

                  const SizedBox(height: 24),

                  // Approvals Panel
                  const ApprovalsPanel(),

                  const SizedBox(height: 24),

                  // Quick Links
                  const QuickLinksSection(),

                  const SizedBox(height: 24),

                  // Compliance Card
                  const ComplianceCard(),

                  const SizedBox(
                    height: 100,
                  ), // Bottom padding for nav bar content
                ],
              ),
            ),
    );
  }
}
