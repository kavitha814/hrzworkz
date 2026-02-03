import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/dashboard_state.dart';

// 1. The Notifier (ViewModel)
// Think of this as the "Controller" or "Manager".
// It holds the state and defines methods to change it.
// 1. The Notifier (ViewModel)
// Think of this as the "Controller" or "Manager".
// It holds the state and defines methods to change it.
class DashboardNotifier extends Notifier<DashboardState> {
  @override
  DashboardState build() {
    // Automatically load data when initialized
    // delaying slightly to avoid side-effects during build
    Future.microtask(() => loadDashboardData());
    return DashboardState.initial();
  }

  // Method to fetch data (simulating an API call)
  Future<void> loadDashboardData() async {
    // 1. Set loading to true
    // Check if mounted to avoid setting state after disposal (though Notifier handles this usually)
    state = state.copyWith(isLoading: true);

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // 2. Update with "Success" data
    state = state.copyWith(
      isLoading: false,
      user: const UserProfile(
        name: 'K. Ashok Kumar',
        role: 'Admin (Managing Director)',
        imageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026024d',
      ),
      stats: [
        DashboardStat(label: 'Employees on\nLeave', value: '0', status: 'info'),
        DashboardStat(
          label: 'Scheduled\nMeetings',
          value: '10',
          status: 'warning',
        ),
        DashboardStat(label: 'Expected\nVisitors', value: '10', status: 'good'),
        DashboardStat(label: 'Arrived\nVehicles', value: '10', status: 'alert'),
      ],
    );
  }

  // Method to change the selected tab
  void setTabIndex(int index) {
    state = state.copyWith(selectedIndex: index);
  }
}

// 2. The Provider
// This is the variable you will use in your Widgets to access the Notifier.
final dashboardProvider = NotifierProvider<DashboardNotifier, DashboardState>(
  DashboardNotifier.new,
);
