import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:provider/provider.dart';

import '../providr/auth_provider.dart';
import '../widget/elevated_button.dart';
import '../widget/text_formfield.dart';
import '../widget/validators.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  static const String name = '/signup';

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  bool _obscurePass = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final authProvider =
    context.read<AuthProvider>();

    final result = await authProvider.signUp(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result["message"] ??
              "Something went wrong",
        ),
      ),
    );

    if (result["success"] == true) {
      Navigator.pushNamed(
        context,
        '/verifyAccount',
        arguments: emailController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 100),

                const Icon(
                  Icons.chat_bubble_rounded,
                  size: 80,
                  color: Colors.blueAccent,
                ),

                const SizedBox(height: 10),

                Text(
                  'ChatBar',
                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge
                      ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 20),

                CustomTextFormField(
                  controller: nameController,
                  hintText: 'Full Name',
                  labelText: 'Name',
                  validator: (value) =>
                      Validators.validateInput(
                        value,
                        'Enter your name',
                      ),
                ),

                const SizedBox(height: 10),

                CustomTextFormField(
                  controller: emailController,
                  hintText: 'Email',
                  labelText: 'Email',
                  validator:
                  Validators.validateEmail,
                ),

                const SizedBox(height: 10),

                CustomTextFormField(
                  controller: passwordController,
                  obscureText: _obscurePass,
                  hintText: 'Password',
                  labelText: 'Password',
                  validator:
                  Validators.validatePassword,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _obscurePass =
                        !_obscurePass;
                      });
                    },
                    icon: Icon(
                      _obscurePass
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                Consumer<AuthProvider>(
                  builder:
                      (context, authProvider, child) {
                    if (authProvider.isLoading) {
                      return const CircularProgressIndicator();
                    }

                    return CustomElevatedButton(
                      text: "Signup",
                      onPressed: _signup,
                    );
                  },
                ),

                const SizedBox(height: 20),

                RichText(
                  text: TextSpan(
                    text:
                    'Already have an account? ',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(
                      color: Colors.white,
                    ),
                    children: [
                      TextSpan(
                        text: 'Sign In',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                          color:
                          Colors.blueAccent,
                          fontWeight:
                          FontWeight.bold,
                        ),
                        recognizer:
                        TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushNamed(
                              context,
                              '/signin',
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}