import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../providers/dashboard_provider.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/stat_card.dart';
import 'widgets/announcement_card.dart';
import 'widgets/vehicle_entry_card.dart';
import 'widgets/approval_list.dart';
import 'widgets/quick_link_item.dart';
import 'widgets/compliance_card.dart';
import 'widgets/custom_bottom_nav.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    // 1. WATCH the provider.
    // This tells the widget: "Rebuild whenever 'dashboardProvider' changes."
    final dashboardState = ref.watch(dashboardProvider);

    // 2. Handle Loading State
    if (dashboardState.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primaryGreen),
        ),
      );
    }

    // 3. Use the Data
    final stats = dashboardState.stats;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        fit: StackFit.expand, // Ensure stack fills screen
        children: [
          // Main Scrollable Content
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Area with Stats Overlap
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    const DashboardHeader(), // ideally, pass user data here
                    // Stats Row
                    Positioned(
                      bottom: -40, // Overlap amount
                      left: 20,
                      right: 20,
                      child: Row(
                        children: [
                          if (stats.isNotEmpty) ...[
                            StatCard(
                              value: stats[0].value,
                              label: stats[0].label,
                              valueColor: Colors.blue,
                            ),
                            StatCard(
                              value: stats[1].value,
                              label: stats[1].label,
                              valueColor: Colors.orange,
                            ),
                            StatCard(
                              value: stats[2].value,
                              label: stats[2].label,
                              valueColor: Colors.green,
                            ),
                            StatCard(
                              value: stats[3].value,
                              label: stats[3].label,
                              valueColor: Colors.orange,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 60), // Space for the overlapping cards
                // Latest Updates
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Latest Updates',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: const [
                        AnnouncementCard(),
                        SizedBox(width: 15),
                        VehicleEntryCard(),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Approvals
                const ApprovalList(),

                // Quick Links
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Quick Links',
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.tune,
                            size: 16,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Customize',
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      QuickLinkItem(
                        label: 'Add\nEmployee',
                        icon: Icons.person_add_alt_1,
                        onTap: () {},
                      ),
                      QuickLinkItem(
                        label: 'Schedule\nMeeting',
                        icon: Icons.calendar_month,
                        onTap: () {},
                      ),
                      QuickLinkItem(
                        label: 'Visitor\nPass',
                        icon: Icons.badge,
                        onTap: () {},
                      ),
                      QuickLinkItem(
                        label: 'Raise\nCompliance',
                        icon: Icons.assignment_late,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Compliance Card
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: ComplianceCard(),
                ),

                const SizedBox(height: 100), // Bottom padding for nav bar
              ],
            ),
          ),

          // Bottom Nav
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomBottomNavBar(
              // 4. Use state from provider
              selectedIndex: dashboardState.selectedIndex,
              onItemSelected: (index) {
                // 5. Update state via provider
                ref.read(dashboardProvider.notifier).setTabIndex(index);
              },
            ),
          ),
        ],
      ),
    );
  }
}
