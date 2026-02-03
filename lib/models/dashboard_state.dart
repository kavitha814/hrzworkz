class UserProfile {
  final String name;
  final String role;
  final String imageUrl;

  const UserProfile({
    required this.name,
    required this.role,
    required this.imageUrl,
  });
}

class DashboardStat {
  final String label;
  final String value;
  final String status; // For color logic ('alert', 'warning', 'good', 'info')

  const DashboardStat({
    required this.label,
    required this.value,
    this.status = 'info',
  });
}

class DashboardState {
  final int selectedIndex;
  final UserProfile user;
  final List<DashboardStat> stats;
  final bool isLoading;

  const DashboardState({
    this.selectedIndex = 0,
    required this.user,
    required this.stats,
    this.isLoading = false,
  });

  // Helper to copy state efficiently (immutability)
  DashboardState copyWith({
    int? selectedIndex,
    UserProfile? user,
    List<DashboardStat>? stats,
    bool? isLoading,
  }) {
    return DashboardState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      user: user ?? this.user,
      stats: stats ?? this.stats,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  // Initial Empty State
  static DashboardState initial() {
    return const DashboardState(
      user: UserProfile(name: 'Loading...', role: '', imageUrl: ''),
      stats: [],
      isLoading: true,
    );
  }
}
