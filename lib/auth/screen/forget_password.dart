import 'package:flutter/material.dart';

import '../widget/elevated_button.dart';
import '../widget/text_formfield.dart';
import '../widget/validators.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  static const String name = '/forgetpassword';

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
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
                Text(
                  'Enter your email to receive an OTP',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                      ),
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  controller: emailController,
                  hintText: 'Email',
                  labelText: "Email",
                  validator: (input) => Validators.validateEmail(input),
                ),

                const SizedBox(height: 40),

                  CustomElevatedButton(
                      text: 'Get Code',
                      onPressed: _onGetCode,
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/signin');
                  },
                  child: Text(
                    'Back SignIn?',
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

  Future<void> _onGetCode() async {
   // if (!_formKey.currentState!.validate()) {
    //}
    Navigator.pushNamed(context, '/verifyAccount');

  }
}
