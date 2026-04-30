import 'package:flutter/material.dart';
import 'package:projetofinanceiro/common/widgets/primary_buttom.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
Future<dynamic> customShowModalBottomSheet(BuildContext context) {
  return showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(38) , topRight: Radius.circular(38)),
      ),
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(38) , topRight: Radius.circular(38)),
          ),
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Ops! Algo deu errado',
                  style: AppTextStyles.mediumText20.copyWith(
                      color: AppColors.inicialText,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                  child: PrimaryButton(text: 'Tentar Novamente', onPressed: () => Navigator.pop(context),),
                )
              ],
            ),
          ),
        );
      }
  );
}