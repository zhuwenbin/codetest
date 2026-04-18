class Validator {
  static const int _phoneLength = 11;

  static bool isValidPhone(String? phone) {
    if (phone == null || phone.isEmpty) {
      return false;
    }

    if (phone.length != _phoneLength) {
      return false;
    }

    final RegExp phoneRegex = RegExp(r'^1[3-9]\d{9}$');
    return phoneRegex.hasMatch(phone);
  }

  static bool isValidPassword(String? password) {
    if (password == null || password.isEmpty) {
      return false;
    }

    if (password.length < 6) {
      return false;
    }

    if (password.length > 20) {
      return false;
    }

    return true;
  }

  static bool isValidPasswordComplexity(String? password) {
    if (!isValidPassword(password)) {
      return false;
    }

    bool hasUppercase = password!.contains(RegExp(r'[A-Z]'));
    bool hasLowercase = password.contains(RegExp(r'[a-z]'));
    bool hasDigits = password.contains(RegExp(r'[0-9]'));
    bool hasSpecialCharacters = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    int complexity = 0;
    if (hasUppercase) complexity++;
    if (hasLowercase) complexity++;
    if (hasDigits) complexity++;
    if (hasSpecialCharacters) complexity++;

    return complexity >= 2;
  }

  static bool isValidVerifyCode(String? code) {
    if (code == null || code.isEmpty) {
      return false;
    }

    if (code.length != 6) {
      return false;
    }

    final RegExp codeRegex = RegExp(r'^\d{6}$');
    return codeRegex.hasMatch(code);
  }

  static bool isValidNickname(String? nickname) {
    if (nickname == null || nickname.isEmpty) {
      return false;
    }

    if (nickname.length < 2) {
      return false;
    }

    if (nickname.length > 20) {
      return false;
    }

    final RegExp nicknameRegex = RegExp(r'^[\u4e00-\u9fa5a-zA-Z0-9_]+$');
    return nicknameRegex.hasMatch(nickname);
  }

  static String? getPhoneError(String? phone) {
    if (phone == null || phone.isEmpty) {
      return '请输入手机号';
    }

    if (phone.length != _phoneLength) {
      return '手机号长度应为11位';
    }

    if (!isValidPhone(phone)) {
      return '请输入正确的手机号格式';
    }

    return null;
  }

  static String? getPasswordError(String? password) {
    if (password == null || password.isEmpty) {
      return '请输入密码';
    }

    if (password.length < 6) {
      return '密码长度不能少于6位';
    }

    if (password.length > 20) {
      return '密码长度不能超过20位';
    }

    return null;
  }

  static String? getConfirmPasswordError(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return '请确认密码';
    }

    if (password != confirmPassword) {
      return '两次输入的密码不一致';
    }

    return null;
  }

  static String? getVerifyCodeError(String? code) {
    if (code == null || code.isEmpty) {
      return '请输入验证码';
    }

    if (code.length != 6) {
      return '验证码应为6位数字';
    }

    if (!isValidVerifyCode(code)) {
      return '请输入正确的验证码';
    }

    return null;
  }

  static String? getNicknameError(String? nickname) {
    if (nickname == null || nickname.isEmpty) {
      return '请输入昵称';
    }

    if (nickname.length < 2) {
      return '昵称长度不能少于2位';
    }

    if (nickname.length > 20) {
      return '昵称长度不能超过20位';
    }

    if (!isValidNickname(nickname)) {
      return '昵称只能包含中文、英文、数字和下划线';
    }

    return null;
  }
}
