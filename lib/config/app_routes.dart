import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/dashboard/presentation/pages/dashboard_page.dart';
import '../features/dashboard/presentation/pages/main_shell_page.dart';

// Placeholder Pages for Navigation Tabs
class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(child: Text(title, style: const TextStyle(fontSize: 24))),
  );
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey =
    GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/dashboard',
  routes: [
    // ShellRoute for Bottom Navigation
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return MainShellPage(child: child);
      },
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardPage(),
        ),
        GoRoute(
          path: '/appointments',
          builder: (context, state) => const PlaceholderPage('Appointments'),
        ),
        GoRoute(
          path: '/meeting',
          builder: (context, state) => const PlaceholderPage('Meeting'),
        ),
        GoRoute(
          path: '/compliance',
          builder: (context, state) => const PlaceholderPage('Compliance'),
        ),
        GoRoute(
          path: '/more',
          builder: (context, state) => const PlaceholderPage('More'),
        ),
      ],
    ),
  ],
);
