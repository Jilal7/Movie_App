extension StringExtension on String{
  bool get isValidEmail {
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }
  bool get hasMinLength => length >= 8;

  bool get hasUppercase => contains(RegExp(r'[A-Z]'));

  bool get hasLowercase => contains(RegExp(r'[a-z]'));

  bool get hasNumber => contains(RegExp(r'[0-9]'));

  bool get hasSpecialChar => contains(RegExp(r'[!@#\$&*~%^]'));

  bool get isValidPassword =>
          hasMinLength &&
          hasUppercase &&
          hasLowercase &&
          hasNumber &&
          hasSpecialChar;
}
