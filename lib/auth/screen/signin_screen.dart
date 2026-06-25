import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providr/auth_provider.dart';
import '../widget/elevated_button.dart';
import 'package:flutter/gestures.dart';

import '../widget/text_formfield.dart';
import '../widget/validators.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  static const String name = '/signin';

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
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
                  controller: emailController,
                  hintText: 'Email',
                  labelText: "Email",
                  validator: (String? value) => Validators.validateEmail(value),
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  controller: passwordController,
                  hintText: 'Password',
                  labelText: "Password",
                  obscureText: true,
                  validator: (input) => Validators.validatePassword(input),
                ),
                const SizedBox(height: 40),


                Consumer<AuthProvider>(
                  builder: (context,authProvider,child) {
                    return  CustomElevatedButton(
                        text: 'sign in',
                      onPressed: () async{


                          if (!_formKey.currentState!.validate())  return;
                          final result = await authProvider.login(
                            email: emailController.text,
                            password: passwordController.text,
                          );

                          if (!mounted) return;
                          print(result);

                          if (result["success"]) {
                            Navigator.pushReplacementNamed(
                              context,'/home'

                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(result["message"])),
                            );
                          }


                      },);
                  }
                ),




                const SizedBox(height: 20),
                RichText(
                  text: TextSpan(
                    text: 'Don\'t have an account? ',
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
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/forgetpassword');
                  },
                  child: Text(
                    'Forgot Password?',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }


  }

