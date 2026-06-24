import 'package:flutter/material.dart';

import '../auth/screen/signin_screen.dart';
import '../auth/screen/signup_screen.dart';
import '../auth/screen/splash_screen.dart';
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




    }




    return MaterialPageRoute(builder: (context)=>widget);
  }

}