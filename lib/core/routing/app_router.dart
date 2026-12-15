
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_status_provider.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/student_login_screen.dart';
import '../../features/auth/screens/student_register_screen.dart';
import '../../features/auth/screens/client_login_screen.dart';

import '../../features/student/screens/student_home_screen.dart';
import '../../features/student/screens/student_search_screen.dart';
import '../../features/student/screens/student_favorites_screen.dart';
import '../../features/student/screens/student_enquiries_screen.dart';
import '../../features/student/screens/student_profile_screen.dart';

import '../../features/client/dashboard/client_dashboard_screen.dart';
import '../../features/client/dashboard/screens/client_institute_screen.dart';

import '../widgets/misc/placeholder_screen.dart';
import 'route_guard.dart';
import 'route_paths.dart';

const _studentTabs = [
  (path: RoutePaths.studentHome, icon: Icons.home_outlined, label: 'Home'),
  (path: RoutePaths.studentSearch, icon: Icons.search, label: 'Search'),
  (path: RoutePaths.studentFavorites, icon: Icons.bookmark_border, label: 'Saved'),
  (path: RoutePaths.studentEnquiries, icon: Icons.mail_outline, label: 'Enquiries'),
  (path: RoutePaths.studentProfile, icon: Icons.person_outline, label: 'Profile'),
];

const _clientTabs = [
  (path: RoutePaths.clientDashboard, icon: Icons.dashboard_outlined, label: 'Dashboard'),
  (path: RoutePaths.clientInstitute, icon: Icons.apartment_outlined, label: 'Institute'),
  (path: RoutePaths.clientEnquiries, icon: Icons.mail_outline, label: 'Enquiries'),
  (path: RoutePaths.clientAccount, icon: Icons.person_outline, label: 'Account'),
];

final appRouterProvider = Provider<GoRouter>((ref) {
  final authStatusNotifier = ValueNotifier(ref.read(authStatusProvider));
  ref.listen(authStatusProvider, (_, next) {
    authStatusNotifier.value = next;
  });

  ref.onDispose(() {
    authStatusNotifier.dispose();
  });

  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: authStatusNotifier,
    redirect: (context, state) {
      final status = ref.read(authStatusProvider);

      if (state.matchedLocation == RoutePaths.splash) {
        return null;
      }

      return resolveRedirect(
        status: status,
        path: state.matchedLocation,
      );
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.studentLogin,
        builder: (context, state) => const StudentLoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.studentRegister,
        builder: (context, state) => const StudentRegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.clientLogin,
        builder: (context, state) => const ClientLoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.clientPending,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Application Pending'),
      ),

      // Student shell
      ShellRoute(
        builder: (context, state, child) => _AppShell(
          tabs: _studentTabs,
          currentPath: state.matchedLocation,
          child: child,
        ),
        routes: [
          for (final tab in _studentTabs)
            GoRoute(
              path: tab.path,
              builder: (context, state) {
                if (tab.path == RoutePaths.studentHome) {
                  return const StudentHomeScreen();
                }
                if (tab.path == RoutePaths.studentSearch) {
                  return const StudentSearchScreen();
                }
                if (tab.path == RoutePaths.studentFavorites) {
                  return const StudentFavoritesScreen();
                }
                if (tab.path == RoutePaths.studentEnquiries) {
                  return const StudentEnquiriesScreen();
                }
                if (tab.path == RoutePaths.studentProfile) {
                  return const StudentProfileScreen();
                }

                return PlaceholderScreen(title: tab.label);
              },
            ),
        ],
      ),

      // Client shell
      ShellRoute(
        builder: (context, state, child) => _AppShell(
          tabs: _clientTabs,
          currentPath: state.matchedLocation,
          child: child,
        ),
        routes: [
          for (final tab in _clientTabs)
            GoRoute(
              path: tab.path,
              builder: (context, state) {
                if (tab.path == RoutePaths.clientDashboard) {
                  return const ClientDashboardScreen();
                }
                if (tab.path == RoutePaths.clientInstitute) {
                  return const ClientInstituteScreen();
                }

                return PlaceholderScreen(title: tab.label);
              },
            ),
        ],
      ),
    ],
  );
});

typedef _Tab = ({String path, IconData icon, String label});

class _AppShell extends StatelessWidget {
  final List<_Tab> tabs;
  final String currentPath;
  final Widget child;

  const _AppShell({
    required this.tabs,
    required this.currentPath,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final currentIndex = tabs.indexWhere((tab) => tab.path == currentPath);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex < 0 ? 0 : currentIndex,
        onDestinationSelected: (index) {
          context.go(tabs[index].path);
        },
        destinations: [
          for (final tab in tabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}