import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/accout/presentation/pages/account_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/categories/presentation/pages/categories_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
//import '../../features/account/presentation/pages/account_page.dart';
import '../../shared/layouts/main_layout.dart';

class AppRouter {
  AppRouter._();

  // Route Names
  static const String home = 'home';
  static const String categories = 'categories';
  static const String cart = 'cart';
  static const String account = 'account';

  // Route Paths
  static const String homePath = '/';
  static const String categoriesPath = '/categories';
  static const String cartPath = '/cart';
  static const String accountPath = '/account';

  // Navigator Keys
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
  GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
  GlobalKey<NavigatorState>(debugLabel: 'shell');

  // Router Configuration
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: homePath,
    debugLogDiagnostics: true,
    routes: [
      // Shell Route for Main Layout (AppBar + NavBar)
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainLayout(child: child);
        },
        routes: [
          // Home Route
          GoRoute(
            path: homePath,
            name: home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomePage(),
            ),
          ),

          // Categories Route
          GoRoute(
            path: categoriesPath,
            name: categories,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CategoriesPage(),
            ),
          ),

          // Cart Route
          GoRoute(
            path: cartPath,
            name: cart,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CartPage(),
            ),
          ),

          // Account Route
          GoRoute(
            path: accountPath,
            name: account,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AccountPage(),
            ),
          ),
        ],
      ),
    ],

    // Error Page
    errorPageBuilder: (context, state) => MaterialPage(
      key: state.pageKey,
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                'Page not found',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                state.uri.toString(),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go(homePath),
                child: const Text('Go Home'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}