import 'package:flutter/material.dart';

class QuickLinkItemModel {
  final String id;
  final String label;
  final IconData icon;
  final String? route;

  const QuickLinkItemModel({
    required this.id,
    required this.label,
    required this.icon,
    this.route,
  });

  // Helper for IconData serialization/deserialization could be complex,
  // but for local preferences, we might store just the ID and "rehydrate" the object from a static map.

  Map<String, dynamic> toJson() {
    return {'id': id};
  }

  factory QuickLinkItemModel.fromId(
    String id,
    List<QuickLinkItemModel> allItems,
  ) {
    return allItems.firstWhere(
      (element) => element.id == id,
      orElse: () => allItems.first,
    );
  }
}

// Static definition of ALL available links
class QuickLinksData {
  static const List<QuickLinkItemModel> allLinks = [
    QuickLinkItemModel(
      id: 'add_employee',
      label: 'Add\nEmployee',
      icon: Icons.person_add_alt_1,
    ),
    QuickLinkItemModel(
      id: 'schedule_meeting',
      label: 'Schedule\nMeeting',
      icon: Icons.calendar_month,
    ),
    QuickLinkItemModel(
      id: 'visitor_pass',
      label: 'Visitor\nPass',
      icon: Icons.confirmation_number_outlined,
    ),
    QuickLinkItemModel(
      id: 'raise_compliance',
      label: 'Raise\nCompliance',
      icon: Icons.assignment_late_outlined,
    ),

    // Available items
    QuickLinkItemModel(
      id: 'request_leave',
      label: 'Request\nLeave',
      icon: Icons.calendar_today_outlined,
    ),
    QuickLinkItemModel(
      id: 'add_feedback',
      label: 'Add\nFeedback',
      icon: Icons.rate_review_outlined,
    ),
    QuickLinkItemModel(
      id: 'vehicle_entry',
      label: 'Vehicle\nEntry',
      icon: Icons.local_shipping_outlined,
    ),
    QuickLinkItemModel(
      id: 'add_announcement',
      label: 'Add\nAnnouncement',
      icon: Icons.campaign_outlined,
    ),
    QuickLinkItemModel(
      id: 'create_meeting',
      label: 'Create\nMeeting',
      icon: Icons.groups_outlined,
    ),
  ];

  static const List<String> defaultIds = [
    'add_employee',
    'schedule_meeting',
    'visitor_pass',
    'raise_compliance',
  ];
}
