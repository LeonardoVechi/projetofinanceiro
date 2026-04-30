import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:projetofinanceiro/common/utils/uppercase_text_input_formatter.dart';
import 'package:projetofinanceiro/common/utils/validator.dart';
import 'package:projetofinanceiro/common/widgets/password_form_field.dart';
import 'package:projetofinanceiro/features/sign_up/sign_up_controller.dart';
import 'package:projetofinanceiro/features/sign_up/sign_up_state.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/app_text_styles.dart';
import '../../common/widgets/custom_bottom_sheet.dart';
import '../../common/widgets/custom_circular_progress_indicator.dart';
import '../../common/widgets/custom_text_buttom.dart';
import '../../common/widgets/custom_text_form_field.dart';
import '../../common/widgets/primary_buttom.dart';


class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _controller = SignUpController();
  @override
  void dispose() {
    // TODO: implement dispose
    _passwordController.dispose();
    super.dispose();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller.addListener((){
      if(_controller.state is SignUpLoadingState) {
        showDialog(context: context, builder: (context) => Center(child: CustomCircularProgressIndicator(),));
      }
      if(_controller.state is SignUpSuccessState) {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context) => Scaffold(body: Center(child: Text('Nova tela'),),)));
      }
    if (_controller.state is SignUpErrorState){
      customShowModalBottomSheet(context);
    }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Spend Smarter',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.mediumText.copyWith(color: AppColors.inicialText),
                ),
                Text(
                  'Save More',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.mediumText.copyWith(color: AppColors.inicialText),
                ),
                Image.asset('assets/images/signup.png'),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextFormField(
                        labelText: 'your name',
                        hintText: 'JOAO SILVA',
                        inputFormatters: [
                          UppercaseTextInputFormatter(),
                        ],
                        validator: Validator.validateName,
                      ),
                      CustomTextFormField(
                        labelText: 'your email',
                        hintText: 'joao@gmail.com',
                        validator: Validator.validateEmail,
                      ),
                      PasswordFormField(
                        controller: _passwordController,
                        labelText: 'choose your password',
                        hintText: '*************',
                        validator: Validator.validatePassword,
                        helperText: 'Must have 8 characters, 1 capital letter and 1 number',
                      ),
                      PasswordFormField(
                        labelText: 'confirm your password',
                        hintText: '*************',
                        validator: (value) => Validator.validateConfirmPassword( _passwordController.text, value ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: PrimaryButton(
                    text: 'Sign Up',
                    onPressed: () {
                      final valid = _formKey.currentState!.validate();
                      if(valid){
                        _controller.doSignUp();
                      }
                    else {log('Erro ao logar');}
                    },
                  ),
                ),
                CustomTextButtom(
                  onPressed: () => log('tap'),
                  children: [
                    Text(
                      'Already have account? ',
                      style: AppTextStyles.smallText.copyWith(color: AppColors.loginText),
                    ),
                    Text(
                      'Sign in',
                      style:  AppTextStyles.smallText.copyWith(color: AppColors.inicialText),
                    ),
                  ],
                ),
                SizedBox(height: 60,),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


