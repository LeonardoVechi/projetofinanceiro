class Validator {
  Validator._();
  static String? validateName(String? value) {
    final condition  = RegExp(r"((\ *)[\wáéíóúñ]+(\ *)+)+");
    if (value == null || value.trim().isEmpty) {
      return "Este campo não pode ser vazio";
    }
    if (value != null && !condition.hasMatch(value)) {
      return "Nome inválido";
    }
    return null;
  }
  static String? validateEmail(String? value) {
    final condition  = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (value == null || value.trim().isEmpty) {
      return "Este campo não pode ser vazio";
    }
    if (value != null && !condition.hasMatch(value)) {
      return "Email inválido";
    }
    return null;
  }
  static String? validatePassword(String? value) {
    final condition  = RegExp(r"^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[a-zA-Z]).{8,}$");
    if (value == null || value.trim().isEmpty) {
      return "Este campo não pode ser vazio";
    }
    if (value != null && !condition.hasMatch(value)) {
      return "Senha inválida";
    }
    return null;
  }
  static String? validateConfirmPassword(String? first, String? second) {
   if(first != second) {
     return "As senhas devem ser iguais";
   }
   return null;
  }
}

