import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';

// -----------------------------------------------------------------------------
// STATS ROW
// -----------------------------------------------------------------------------
class DashboardStatsRow extends StatelessWidget {
  const DashboardStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _StatCard('10', 'Employees on\nLeave', Colors.blue),
          _StatCard('03', 'Scheduled\nMeetings', Colors.orange),
          _StatCard('07', 'Expected\nVisitors', Colors.green),
          _StatCard('03', 'Arrived\nVehicles', Colors.orange),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color valueColor;

  const _StatCard(this.value, this.label, this.valueColor);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person_outline,
                  size: 14,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(width: 4),
                Text(
                  value,
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: valueColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 10,
                color: AppColors.textGrey,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// UPDATES LIST
// -----------------------------------------------------------------------------
class LatestUpdatesSection extends StatelessWidget {
  const LatestUpdatesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Latest Updates',
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              _UpdateCard(
                tag: 'Announcement',
                tagColor: Colors.blue.shade300,
                content: Text(
                  'New Policies Start Next Week.\nMore Info Coming Soon.',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: AppColors.textDark,
                  ),
                  maxLines: 2,
                ),
                footer: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'View all >',
                    style: GoogleFonts.outfit(fontSize: 10, color: Colors.blue),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              _UpdateCard(
                tag: 'Vehicle Entry',
                tagColor: Colors.green.shade400,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TN 58 AA 0126',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'HR solutions, Surat',
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        color: Colors.cyan,
                      ),
                    ),
                  ],
                ),
                footer: Row(
                  mainAxisAlignment: MainAxisAlignment
                      .spaceBetween, // Should be space between but width constrains
                  children: [
                    _TimeInfo('Checked In', '10:30 AM'),
                    const SizedBox(width: 10),
                    _TimeInfo('Checked Out', '-'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _UpdateCard extends StatelessWidget {
  final String tag;
  final Color tagColor;
  final Widget content;
  final Widget footer;

  const _UpdateCard({
    required this.tag,
    required this.tagColor,
    required this.content,
    required this.footer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tagColor.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: tagColor.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: tagColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              tag,
              style: GoogleFonts.outfit(fontSize: 10, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          content,
          const SizedBox(height: 12),
          Align(alignment: Alignment.centerRight, child: footer),
        ],
      ),
    );
  }
}

class _TimeInfo extends StatelessWidget {
  final String label, time;
  const _TimeInfo(this.label, this.time);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.outfit(fontSize: 8, color: Colors.grey)),
        Text(
          time,
          style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// APPROVALS PANEL
// -----------------------------------------------------------------------------
class ApprovalsPanel extends StatelessWidget {
  const ApprovalsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.approvalGradientStart,
            AppColors.approvalGradientEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: SizedBox(
        height: 120,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            _ApprovalItem(
              icon: Icons.assignment_ind,
              label: 'Leave\nApprovals',
              badge: '5',
            ),
            const VerticalDivider(
              color: Colors.white30,
              indent: 10,
              endIndent: 10,
            ),
            _AvatarItem('C.Rajesh', '1'),
            _AvatarItem('M.Sarjin', '2'),
            _AvatarItem('F.Ramesh', '3'),
            _AvatarItem('R.Raja', '4'),
            const VerticalDivider(
              color: Colors.white30,
              indent: 10,
              endIndent: 10,
            ),
            _ApprovalItem(
              icon: Icons.chevron_right,
              label: 'View all',
              isAction: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _ApprovalItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? badge;
  final bool isAction;

  const _ApprovalItem({
    required this.icon,
    required this.label,
    this.badge,
    this.isAction = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isAction ? Colors.orange : Colors.orange,
                size: 20,
              ),
            ),
            if (badge != null)
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    badge!,
                    style: GoogleFonts.outfit(fontSize: 8, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
        if (!isAction) ...[
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 9,
              color: Colors.brown.shade800,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}

class _AvatarItem extends StatelessWidget {
  final String name, id;
  const _AvatarItem(this.name, this.id);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=$id'),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: GoogleFonts.outfit(
              fontSize: 10,
              color: Colors.brown.shade800,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// COMPLIANCE CARD
// -----------------------------------------------------------------------------
class ComplianceCard extends StatelessWidget {
  const ComplianceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.complianceGreen.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Tab
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: const BoxDecoration(
                color: AppColors.complianceGreen,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Text(
                'Compliance',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/150?u=5',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'K. Suresh',
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade100,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'Department',
                                  style: GoogleFonts.outfit(
                                    fontSize: 8,
                                    color: Colors.brown,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'ATM20252534',
                            style: GoogleFonts.outfit(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.history, size: 12),
                          const SizedBox(width: 4),
                          Text(
                            'Pending Status',
                            style: GoogleFonts.outfit(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Lorem ipsum dolor sit amet consectetur. Fusce sem rutrum blandit feugiat.',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: AppColors.textDark,
                  ),
                ),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Location',
                          style: GoogleFonts.outfit(fontSize: 12),
                        ),
                      ],
                    ),
                    Text(
                      'Assigned to Electrical',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
