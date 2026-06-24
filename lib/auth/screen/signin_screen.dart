import 'package:flutter/material.dart';

import '../widget/elevated_button.dart';
import 'package:flutter/gestures.dart';

import '../widget/text_formfield.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  static const String name = '/signin';

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold( body: SizedBox(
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
              hintText: 'Email',
              labelText: "Email",
            ),
            const SizedBox(height: 10),

            CustomTextFormField(
              hintText: 'Password',
              labelText: "Password",
              obscureText: true,
            ),

            const SizedBox(height: 40),

            CustomElevatedButton(
              text: 'Sign In',
              onPressed: () {},
            ),


            const SizedBox(height: 20),

            RichText(
              text: TextSpan(
                text: 'Don\t have an account? ',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
                children: [
                  TextSpan(
                    text: 'Sign Up',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.pushNamed(context, '/signup');
                      },
                  ),


                ],
              ),
            ),

            TextButton(onPressed: (){

              Navigator.pushNamed(context, '/forgetpassword');
            },
                child: Text('Forgot Password?',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                ),
                )),











            const Spacer(),
          ],
        ),
      ),
    ),
    );
  }
}

