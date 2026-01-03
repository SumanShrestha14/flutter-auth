import 'package:flutter/material.dart';
import 'package:flutter_authentication_system/presentation/auth/pages/sign_up.dart';
import 'package:flutter_authentication_system/service_locator.dart';

void main() {
  setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: MaterialApp(title: 'Flutter Authentication System', home: SignUp()),
    );
  }
}
