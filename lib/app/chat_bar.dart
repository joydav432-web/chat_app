


import 'package:chat_app/app/app_theme.dart';
import 'package:chat_app/app/routes.dart';
import 'package:flutter/material.dart';

import '../auth/screen/splash_screen.dart';

class ChatBar extends StatefulWidget {
  const ChatBar({super.key});

  @override
  State<ChatBar> createState() => _ChatBarState();
}

class _ChatBarState extends State<ChatBar> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: SplashScreen.name,
      onGenerateRoute: AppRoutes.onGenarateRoute,



    );
  }
}
