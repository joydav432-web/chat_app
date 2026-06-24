import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  static const String name = '/signup';

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(),

            const Icon(
              Icons.chat_bubble_rounded,
              size: 80,
              color: Colors.blueAccent,
            ),

            const SizedBox(height: 32),

            Text(
              'ChatBar',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                letterSpacing: 2,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),




            const Spacer(),
          ],
        ),
      ),
    );
  }
}