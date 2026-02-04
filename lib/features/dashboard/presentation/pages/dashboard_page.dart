import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_body_widgets.dart';
import '../widgets/quick_links_section.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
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

            const SizedBox(height: 100), // Bottom padding for nav bar content
          ],
        ),
      ),
    );
  }
}
