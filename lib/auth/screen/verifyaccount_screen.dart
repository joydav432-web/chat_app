import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providr/auth_provider.dart';
import '../widget/elevated_button.dart';
import '../widget/text_formfield.dart';
import '../widget/validators.dart';

class VerifyAccountScreen extends StatefulWidget {
  const VerifyAccountScreen({
    super.key,
    required this.email,
  });

  final String email;

  static const String name = '/verifyAccount';

  @override
  State<VerifyAccountScreen> createState() =>
      _VerifyAccountScreenState();
}

class _VerifyAccountScreenState
    extends State<VerifyAccountScreen> {
  final TextEditingController otpController =
  TextEditingController();

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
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
                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge
                      ?.copyWith(
                    letterSpacing: 2,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  widget.email,
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 20),

                CustomTextFormField(
                  controller: otpController,
                  validator: Validators.validateOtp,
                  hintText: 'Enter OTP',
                  labelText: 'OTP',
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 40),

                Consumer<AuthProvider>(
                  builder:
                      (context, authProvider, child) {
                    if (authProvider.isLoading) {
                      return const CircularProgressIndicator();
                    }

                    return CustomElevatedButton(
                      text: 'Verify OTP',
                      onPressed: () async {
                        if (!_formKey.currentState!
                            .validate()) {
                          return;
                        }

                        final result =
                        await authProvider.verifyOtp(
                          email: widget.email,
                          oneTimeCode:
                          otpController.text.trim(),
                        );

                        if (!mounted) return;
                        print(result);


                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          SnackBar(
                            content: Text(
                              result["message"] ??
                                  "Something went wrong",
                            ),
                          ),
                        );

                        if (result["success"] == true) {
                          Navigator.pushReplacementNamed(
                            context,
                            '/signin',
                          );
                        }
                      },
                    );
                  },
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