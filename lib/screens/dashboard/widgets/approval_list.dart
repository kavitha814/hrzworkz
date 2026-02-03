import 'package:flutter/material.dart';

import 'approval_item.dart';

class ApprovalList extends StatelessWidget {
  const ApprovalList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      margin: const EdgeInsets.symmetric(vertical: 20),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFCC80), // Softer warm yellow
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFFE0B2), // Light Orange
            const Color(0xFFFFB74D), // Medium Orange
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
        borderRadius: BorderRadius.circular(24),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: const [
          ApprovalItem(
            label: 'Leave Approvals',
            icon: Icons.assignment_turned_in,
            badgeCount: 5,
            isSpecial: true,
          ),
          ApprovalItem(
            label: 'C.Rajesh',
            imageUrl: 'https://i.pravatar.cc/150?u=1',
          ),
          ApprovalItem(
            label: 'M.Sarjin',
            imageUrl: 'https://i.pravatar.cc/150?u=2',
          ),
          ApprovalItem(
            label: 'F.Ramesh',
            imageUrl: 'https://i.pravatar.cc/150?u=3',
          ),
          ApprovalItem(
            label: 'R. Raja Lakshmi',
            imageUrl: 'https://i.pravatar.cc/150?u=4',
          ),

          ApprovalItem(
            label: 'Message Approvals',
            icon: Icons.message,
            badgeCount: 2,
            isSpecial: true,
          ),
          ApprovalItem(
            label: 'Visitors Approvals',
            icon: Icons.people_alt,
            badgeCount: 2,
            isSpecial: true,
          ),
        ],
      ),
    );
  }
}
