import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/routes/app_router.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_nav_bar.dart';
import '../widgets/custom_drawer.dart';

class MainLayout extends StatefulWidget {
  final Widget child;

  const MainLayout({
    super.key,
    required this.child,
  });

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  int _getCurrentIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    switch (location) {
      case AppRouter.homePath:
        return 0;
      case AppRouter.categoriesPath:
        return 1;
      case AppRouter.cartPath:
        return 2;
      case AppRouter.accountPath:
        return 3;
      default:
        return 0;
    }
  }

  void _onNavTap(int index) {
    switch (index) {
      case 0:
        context.go(AppRouter.homePath);
        break;
      case 1:
        context.go(AppRouter.categoriesPath);
        break;
      case 2:
        context.go(AppRouter.cartPath);
        break;
      case 3:
        context.go(AppRouter.accountPath);
        break;
    }
  }

  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  @override
  Widget build(BuildContext context) {
    final int currentIndex = _getCurrentIndex(context);

    return Scaffold(
      key: _scaffoldKey,
      extendBody: false,
      extendBodyBehindAppBar: false,
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(
        onLogoPressed: _openDrawer, // ✅ Logo opens drawer
      ),
      drawer: const CustomDrawer(),
      body: widget.child,
      bottomNavigationBar: CustomNavBar(
        currentIndex: currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}