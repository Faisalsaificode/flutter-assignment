class Validators {
  static final _emailReg =
      RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[A-Za-z]{2,}$');

  // ≥ 8 chars, at least one upper, one lower, one digit, one symbol
  static final _passwordReg =
      RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^\w\s]).{8,}$');

  static String? validateEmail(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Email is required';
    if (!_emailReg.hasMatch(value)) return 'Enter a valid email';
    return null;
  }

  static String? validatePassword(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password is required';
    if (!_passwordReg.hasMatch(value)) {
      return 'Min 8 chars, 1 upper, 1 lower, 1 digit, 1 symbol';
    }
    return null;
  }
}
