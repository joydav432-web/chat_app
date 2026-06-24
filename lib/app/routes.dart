import 'package:flutter/material.dart';

import '../auth/screen/splash_screen.dart';
class AppRoutes{

  static Route <dynamic>? onGenarateRoute(RouteSettings settings) {

    Widget widget = SizedBox();

    switch(settings.name) {
      case SplashScreen.name:
        widget = SplashScreen();
        break;


    }




    return MaterialPageRoute(builder: (context)=>widget);
  }

}