import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:projetofinanceiro/features/sign_up/sign_up_state.dart';

class SignUpController extends ChangeNotifier {
  SignUpState state = SignUpInitialState();

  void _changeState (SignUpState newState) {
    state = newState;
    notifyListeners();
  }

  Future<bool> doSignUp() async {
    _changeState(SignUpLoadingState());
    try {
      await Future.delayed(const Duration(seconds: 2));

     // throw Exception('Erro ao logar');
      log('Usuario logado');

      _changeState(SignUpSuccessState());
      return true;
    }
    catch (e) {
      _changeState(SignUpErrorState());
      return false;
    }
  }
}