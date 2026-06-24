import 'package:chat_app/auth/screen/signup_screen.dart';
import 'package:flutter/material.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  
  static const String name = '/splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 8), () {
      Navigator.pushReplacementNamed(context, SignupScreen.name);
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(


          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Spacer(),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.chat_bubble_rounded,
                size: 80,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'ChatBar',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    letterSpacing: 2,
                    color: Colors.white,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              'The simplest way to stay connected',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
            ),

            Spacer(),
            const CircularProgressIndicator(
              color: Colors.blueAccent,
              strokeWidth: 3,
            ),


            const SizedBox(height: 60),

          ],
        ),
      ),
    );
  }
}
