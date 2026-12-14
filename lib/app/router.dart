import 'package:flutter/material.dart';
import 'package:eco_app_front/app/routes.dart';

import 'package:eco_app_front/app/main_shell.dart';
import 'package:eco_app_front/features/onboarding/presentation/pages/splash_page.dart';
import 'package:eco_app_front/features/onboarding/presentation/pages/get_started_page.dart';
import 'package:eco_app_front/features/auth/presentation/pages/sign_in_page.dart';

import 'package:eco_app_front/features/agent_follow_up/presentation/pages/agent_follow_up_page.dart';
import 'package:eco_app_front/features/confirmation_order/presentation/pages/confirmation_order_page.dart';
import 'package:eco_app_front/features/price_list/presentation/pages/price_list_page.dart';


class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings s) {
    switch (s.name) {
      case AppRoutes.priceList:
        return MaterialPageRoute(builder: (_) => const PriceListPage());

      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());

      case AppRoutes.getStarted:
        return MaterialPageRoute(builder: (_) => const GetStartedPage());

      case AppRoutes.signIn:
        return MaterialPageRoute(builder: (_) => const SignInPage());

      case AppRoutes.shell:
        return MaterialPageRoute(builder: (_) => const MainShell());

      // Menu screens should keep the bottom bar visible.
      // If these routes are opened directly (deep link, pushNamed, etc.),
      // we redirect to the Shell and open the Menu tab with the right inner page.
      case AppRoutes.services:
      case AppRoutes.settings:
      case AppRoutes.sections:
      case AppRoutes.paymentMethods:
      case AppRoutes.categories:
        return MaterialPageRoute(
          builder: (_) => MainShell(
            initialIndex: 4,
            initialMenuRoute: s.name ?? AppRoutes.sections,
          ),
        );

      case AppRoutes.agentFollowUp:
        return MaterialPageRoute(builder: (_) => const AgentFollowUpPage());

      case AppRoutes.confirmationOrder:
        return MaterialPageRoute(builder: (_) => const ConfirmationOrderPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Route not found: ${s.name}'),
            ),
          ),
        );
    }
  }
}
