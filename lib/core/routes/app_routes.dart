import 'package:event_app/core/routes/page_routes_name.dart';
import 'package:flutter/material.dart';

import '../../modules/login/pages/forget_password.dart';
import '../../modules/login/pages/login_view.dart';
import '../../modules/login/pages/register_view.dart';
import '../../modules/splash/splash_view.dart';

abstract class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRoutesName.initial:
        return MaterialPageRoute(builder: (_) => const SplashView(),
            settings: settings);

      case PageRoutesName.login:
        return MaterialPageRoute(builder: (_) => const LoginView(),
            settings: settings);
        case PageRoutesName.register:
          return MaterialPageRoute(builder: (_) => const RegisterView(),
              settings: settings);
          case PageRoutesName.forgotPassword:
            return MaterialPageRoute(builder: (_) => const ForgetPassword(),
                settings: settings);

        default:
          return MaterialPageRoute(builder: (_) => const SplashView(),

          );

    }



  }
}