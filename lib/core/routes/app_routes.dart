import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/main_screen.dart';
import '../../features/store/store_list_screen.dart';
import '../../features/store/add_store_screen.dart';
import '../../features/trace/trace_screen.dart';
import '../../features/settings/settings_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

class AppRoutes {
  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/stores',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/stores',
                builder: (context, state) => const StoreListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/trace',
                builder: (context, state) => const TraceScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      // Add other routes here (e.g. Add Store, Store Detail)
      GoRoute(
        path: '/store/add',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AddStoreScreen(),
      ),
    ],
  );
}
