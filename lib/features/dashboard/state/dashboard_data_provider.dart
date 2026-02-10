import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/state/auth_provider.dart';
import '../repository/dashboard_repository.dart';

final dashboardRepositoryProvider = Provider((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return DashboardRepository(dioClient);
});

class DashboardData {
  final List<dynamic> todayTasks;
  final List<dynamic> announcements;
  final bool isLoading;
  final String? error;

  DashboardData({
    this.todayTasks = const [],
    this.announcements = const [],
    this.isLoading = false,
    this.error,
  });

  DashboardData copyWith({
    List<dynamic>? todayTasks,
    List<dynamic>? announcements,
    bool? isLoading,
    String? error,
  }) {
    return DashboardData(
      todayTasks: todayTasks ?? this.todayTasks,
      announcements: announcements ?? this.announcements,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class DashboardDataNotifier extends Notifier<DashboardData> {
  @override
  DashboardData build() {
    return DashboardData();
  }

  Future<void> fetchDashboardData() async {
    final user = ref.read(authProvider).user;
    if (user == null) return;

    state = state.copyWith(isLoading: true, error: null);
    try {
      final repository = ref.read(dashboardRepositoryProvider);
      final results = await Future.wait([
        repository.getTodayTasks(user.employeeId),
        repository.getReceivedAnnouncements(user.id),
      ]);

      state = state.copyWith(
        todayTasks: results[0],
        announcements: results[1],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final dashboardDataProvider =
    NotifierProvider<DashboardDataNotifier, DashboardData>(() {
      return DashboardDataNotifier();
    });
