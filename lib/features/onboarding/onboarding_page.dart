import 'dart:math';

import 'package:flutter/material.dart';
import 'package:projetofinanceiro/common/constants/app_colors.dart';
import 'package:projetofinanceiro/common/constants/app_text_styles.dart';
import '../../common/widgets/custom_text_buttom.dart';
import '../../common/widgets/primary_buttom.dart';


class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 60,),
          Expanded(
            flex: 2,
            child: Container(
              height: 150,
              color: AppColors.onboardingColor,
              child: Image.asset('assets/images/inicial.png'),
            ),
          ),
          Text(
            'Spend Smarter',
            style: AppTextStyles.mediumText.copyWith(color: AppColors.inicialText),
          ),
          Text(
            'Save More',
            style: AppTextStyles.mediumText.copyWith(color: AppColors.inicialText),
          ),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: PrimaryButton(text: 'Get Started', onPressed: () {},),
          ),
          CustomTextButtom(
            onPressed: () => log(1),
            children: [
              Text(
              'Already have account? ',
              style: AppTextStyles.smallText.copyWith(color: AppColors.loginText),
              ),
              Text(
                'Log In',
                style:  AppTextStyles.smallText.copyWith(color: AppColors.inicialText),
              ),
            ],
          ),
          SizedBox(height: 60,),
        ],
      ),
    );
  }
}




