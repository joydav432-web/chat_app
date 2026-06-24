import 'package:flutter/material.dart';

import '../widget/elevated_button.dart';
import '../widget/text_formfield.dart';

class VerifyAccountScreen extends StatefulWidget {
  const VerifyAccountScreen({super.key});
  static const String name = '/verifyAccount';

  @override
  State<VerifyAccountScreen> createState() => _VerifyAccountScreenState();
}

class _VerifyAccountScreenState extends State<VerifyAccountScreen> {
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
                      obscureText: true,
                      hintText: 'Otp',
                      labelText: "Otp",
                    ),



                    const SizedBox(height: 40),

                    CustomElevatedButton(
                      text: 'Verify',
                      onPressed: () {

                        Navigator.pushNamed(context, '/home');
                      },
                    ),


                    const Spacer(),

                  ]


              )
          )
      ),


    );
  }
}
