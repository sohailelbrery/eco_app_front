import 'package:flutter/material.dart';

import 'routes.dart';

import '../features/categories/presentation/pages/categories_page.dart';
import '../features/payment_methods/presentation/pages/payment_methods_page.dart';
import '../features/sections/presentation/pages/sections_page.dart';
import '../features/services/presentation/pages/services_page.dart';
import '../features/settings/presentation/pages/settings_page.dart';
import '../features/price_list/presentation/pages/price_list_page.dart';

class MenuNavigator extends StatefulWidget {
  final VoidCallback? onExit;
  final String initialRoute;

  const MenuNavigator({
    super.key,
    this.onExit,
    this.initialRoute = AppRoutes.sections,
  });

  @override
  State<MenuNavigator> createState() => _MenuNavigatorState();
}

class _MenuNavigatorState extends State<MenuNavigator> {
  final _navKey = GlobalKey<NavigatorState>();

  void _push(String route) => _navKey.currentState?.pushNamed(route);

  Future<void> _maybePopOrExit() async {
    final nav = _navKey.currentState;
    if (nav == null) return;

    if (!nav.canPop()) {
      widget.onExit?.call();
      return;
    }
    await nav.maybePop();
  }

  Route<dynamic> _buildRoute(RouteSettings s) {
    switch (s.name) {
      case AppRoutes.sections:
        return MaterialPageRoute(
          settings: s,
          builder: (_) => SectionsPage(
            onBack: _maybePopOrExit,
            openPaymentMethods: () => _push(AppRoutes.paymentMethods),
            openCategories: () => _push(AppRoutes.categories),
            openServices: () => _push(AppRoutes.services),
            openSettings: () => _push(AppRoutes.settings),
            openPriceList: () => _push(AppRoutes.priceList),
          ),
        );

      case AppRoutes.paymentMethods:
        return MaterialPageRoute(
          settings: s,
          builder: (_) => PaymentMethodsPage(
            onBack: _maybePopOrExit,
            openServices: () => _push(AppRoutes.services),
            openSettings: () => _push(AppRoutes.settings),
          ),
        );

      case AppRoutes.categories:
        return MaterialPageRoute(
          settings: s,
          builder: (_) => const CategoriesPage(),
        );

      case AppRoutes.services:
        return MaterialPageRoute(
          settings: s,
          builder: (_) => const ServicesPage(),
        );

      case AppRoutes.settings:
        return MaterialPageRoute(
          settings: s,
          builder: (_) => const SettingsPage(),
        );

      case AppRoutes.priceList:
        return MaterialPageRoute(
          settings: s,
          builder: (_) => const PriceListPage(),
        );

      default:
      // fallback to sections (and MUST include openPriceList)
        return MaterialPageRoute(
          settings: const RouteSettings(name: AppRoutes.sections),
          builder: (_) => SectionsPage(
            onBack: _maybePopOrExit,
            openPaymentMethods: () => _push(AppRoutes.paymentMethods),
            openCategories: () => _push(AppRoutes.categories),
            openServices: () => _push(AppRoutes.services),
            openSettings: () => _push(AppRoutes.settings),
            openPriceList: () => _push(AppRoutes.priceList),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _maybePopOrExit();
      },
      child: Navigator(
        key: _navKey,
        initialRoute: widget.initialRoute,

        // Prevent generating '/' + '/sections' together (causes Page not found on pop)
        onGenerateInitialRoutes: (nav, initialRouteName) {
          final resolved = (initialRouteName == Navigator.defaultRouteName)
              ? AppRoutes.sections
              : initialRouteName;
          return [_buildRoute(RouteSettings(name: resolved))];
        },

        onGenerateRoute: _buildRoute,
      ),
    );
  }
}
