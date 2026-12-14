import 'package:flutter/material.dart';
import 'package:eco_app_front/app/widgets/app_bottom_bar.dart';
import 'package:eco_app_front/app/menu_navigator.dart';
import 'package:eco_app_front/app/routes.dart';

import 'package:eco_app_front/features/data_display/presentation/pages/data_display_page.dart';
import 'package:eco_app_front/features/points_collection/presentation/pages/points_collection_page.dart';
import 'package:eco_app_front/features/total_waste/presentation/pages/total_waste_page.dart';
import 'package:eco_app_front/features/shopping/presentation/pages/shopping_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    this.initialIndex = 0,
    this.initialMenuRoute,
  });

  final int initialIndex;
  final String? initialMenuRoute;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index;
  late String _menuRoute;

  /// Total Waste tab can start in two internal routes:
  /// - collected
  /// - my recycled
  late String _totalWasteInitialRoute;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, 4).toInt();
    _menuRoute = widget.initialMenuRoute ?? AppRoutes.sections;
    _totalWasteInitialRoute = TotalWastePage.routeCollected;
  }

  void _goTo(int i) {
    if (i == _index) return;

    // If user taps the Menu tab, always start at Sections.
    if (i == 4) {
      setState(() {
        _menuRoute = AppRoutes.sections;
        _index = 4;
      });
      return;
    }

    // If user taps Total Waste tab from the bottom bar, always start at collected.
    if (i == 2) {
      setState(() {
        _totalWasteInitialRoute = TotalWastePage.routeCollected;
        _index = 2;
      });
      return;
    }

    setState(() => _index = i);
  }

  void _openMenuRoute(String route) {
    setState(() {
      _menuRoute = route;
      _index = 4;
    });
  }

  void _openMyRecycledWaste() {
    setState(() {
      _totalWasteInitialRoute = TotalWastePage.routeMyRecycled;
      _index = 2;
    });
  }

  void _handleBack() {
    if (_index != 0) {
      setState(() => _index = 0);
      return;
    }
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBack();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Positioned.fill(
              child: IndexedStack(
                index: _index,
                children: [
                  DataDisplayPage(
                    openCategories: () => _openMenuRoute(AppRoutes.categories),
                    onMyRecycleToday: _openMyRecycledWaste,
                    onRequestPickup: () => _goTo(3),
                  ),
                  PointsCollectionPage(goBackToData: () => _goTo(0)),
                  TotalWastePage(
                    key: ValueKey<String>('waste_$_totalWasteInitialRoute'),
                    initialRoute: _totalWasteInitialRoute,
                  ),
                  const ShoppingPage(),
                  // The Menu tab has its own nested navigator so the bottom bar stays visible.
                  MenuNavigator(
                    key: ValueKey<String>('menu_$_menuRoute'),
                    onExit: () => setState(() => _index = 0),
                    initialRoute: _menuRoute,
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomBar(
                index: _index,
                onTap: _goTo,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
