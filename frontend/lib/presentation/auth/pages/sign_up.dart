import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_authentication_system/common/custom_input.dart';
import 'package:flutter_authentication_system/data/models/signup_request_params.dart';
import 'package:flutter_authentication_system/domain/usecases/signup.dart';
import 'package:flutter_authentication_system/presentation/auth/pages/sign_in.dart';
import 'package:flutter_authentication_system/service_locator.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomInput(
              hintTxt: "Username",
              isObscure: false,
              controller: userNameController,
              prefixIcon: Icons.person,
            ),
            const SizedBox(height: 12),

            CustomInput(
              hintTxt: "Email",
              isObscure: false,
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.email,
            ),
            const SizedBox(height: 12),

            CustomInput(
              hintTxt: "Password",
              isObscure: true,
              controller: passwordController,
              prefixIcon: Icons.lock,
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                sl<SignupUseCase>().call(
                  param: SignupRequestParams(
                    username: userNameController.text,
                    email: emailController.text,
                    password: passwordController.text,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Create Account",
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: RichText(
                text: TextSpan(
                  text: "Already have an account? ",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
                  children: [
                    TextSpan(
                      text: "Login",
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignIn(),
                            ),
                          );
                        },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
