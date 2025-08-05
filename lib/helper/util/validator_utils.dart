

import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/helper/extention/string_extention.dart';

class Validator {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ConstantResources.NAME_REQUIRED;
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ConstantResources.EMAIL_REQUIRED;
    }

    if (!value.trim().isValidEmail) {
      return ConstantResources.ENTER_VALID_EMAIL;
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ConstantResources.PASSWORD_REQUIRED;
    }

    final password = value.trim();

    if (!password.hasMinLength) return ConstantResources.PASSWORD_MUST_EIGHT_CHARACTERS;;
    if (!password.hasUppercase) return ConstantResources.PASSWORD_MUST_ONE_UPPERCASE_LETTER;;
    if (!password.hasLowercase) return ConstantResources.PASSWORD_MUST_ONE_LOWERCASE_LETTER;;
    if (!password.hasNumber) return ConstantResources.PASSWORD_MUST_ONE_NUMBER;;
    if (!password.hasSpecialChar) return ConstantResources.PASSWORD_MUST_ONE_SPECIAL_CHARACTER;

    return null;
  }
}
