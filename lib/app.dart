import 'package:flutter/material.dart';
import 'package:projetofinanceiro/features/onboarding/onboarding_page.dart';
import 'package:projetofinanceiro/features/sign_up/sign_up_page.dart';
import 'package:projetofinanceiro/features/splash/splash_page.dart';
import 'package:projetofinanceiro/themes/default_theme.dart';


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     // theme: defaultTheme,
      home: SignUpPage(),
    );
  }
}
