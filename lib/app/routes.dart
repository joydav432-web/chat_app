import 'package:flutter/material.dart';

import '../auth/screen/forget_password.dart';
import '../auth/screen/signin_screen.dart';
import '../auth/screen/signup_screen.dart';
import '../auth/screen/splash_screen.dart';
import '../auth/screen/verifyaccount_screen.dart';
import '../home/screen/home_screen.dart';
class AppRoutes{

  static Route <dynamic>? onGenarateRoute(RouteSettings settings) {

    Widget widget = SizedBox();

    switch(settings.name) {
      case SplashScreen.name:
        widget = SplashScreen();
        break;


      case HomeScreen.name:
        widget = HomeScreen();
        break;


        case SignupScreen.name:
          widget = SignupScreen();
          break;


          case SigninScreen.name:
            widget = SigninScreen();
            break;

            case ForgetPassword.name:
              widget = ForgetPassword();
              break;

      case VerifyAccountScreen.name:
        final email = settings.arguments as String;

        widget = VerifyAccountScreen(
          email: email,
        );
        break;




    }




    return MaterialPageRoute(builder: (context)=>widget);
  }

}