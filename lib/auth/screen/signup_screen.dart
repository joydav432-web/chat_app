import 'package:chat_app/auth/widget/text_formfield.dart';
import 'package:flutter/material.dart';

import '../widget/elevated_button.dart';
import 'package:flutter/gestures.dart';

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
        child: Padding(
          padding: const EdgeInsets.all(24.0),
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

              const SizedBox(height: 10),

              Text(
                'ChatBar',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  letterSpacing: 2,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),


              ),

              const SizedBox(height: 20),

              CustomTextFormField(

                hintText: 'Full Name',
                labelText: "Name",
              ),
              const SizedBox(height: 10),

              CustomTextFormField(
                hintText: 'Email',
                labelText: "Email",
              ),
              const SizedBox(height: 10),

              CustomTextFormField(
                hintText: 'Password',
                labelText: "Password",
                obscureText: true,
              ),
              const SizedBox(height: 10),

              CustomTextFormField(
                hintText: 'Confirm Password',
                labelText: "Confirm Password",
                obscureText: true,
              ),

              const SizedBox(height: 40),

              CustomElevatedButton(
                text: 'Sign Up',
                onPressed: () {

                  Navigator.pushNamed(context, '/verifyAccount');
                },
              ),


              const SizedBox(height: 20),

              RichText(
                text: TextSpan(
                  text: 'Already have an account? ',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                  ),
                  children: [
                    TextSpan(
                      text: 'Sign In',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pushNamed(context, '/signin');
                        },
                    ),
                  ],
                ),
              ),










              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}