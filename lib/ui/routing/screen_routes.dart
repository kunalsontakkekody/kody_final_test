import 'package:final_kody_test/ui/auth/login_screen.dart';
import 'package:final_kody_test/ui/dashboard/dashboard_screen.dart';
import 'package:final_kody_test/ui/profile/profile_screen.dart';
import 'package:final_kody_test/ui/splash/splash_screen.dart';
import 'package:flutter/cupertino.dart';

abstract class ScreenRoutes {
  static final String initialRoute = "/";

  static final String loginRoute = "login";

  static final String dashRoute = "dash";

  static final String profileRoute = "profile";

  static final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

  static final Map<String, Widget Function(BuildContext)> routes = {
    initialRoute: (context) => const SplashScreen(),
    loginRoute: (context) => const LoginScreen(),
    dashRoute: (context) => const DashboardScreen(),
    profileRoute: (context) => const ProfileScreen(),
  };
}
