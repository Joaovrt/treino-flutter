class EmailValidator {
  static String? validate(String email) {
    if (email.isEmpty) return 'Please enter your email';
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) return 'Please enter a valid email';
    return null;
  }
}

class PasswordValidator {
  static String? validate(String password) {
    if (password.isEmpty) return 'Please enter your password';
    return null;
  }

  static String? validateWithLength(String password, int minLength) {
    if (password.isEmpty) return 'Please enter your password';
    if (password.length < minLength) return 'Password must be at least $minLength characters';
    return null;
  }
}

class ConfirmPasswordValidator {
  static String? validate(String confirmPassword, String password) {
    if (confirmPassword.isEmpty) return 'Please confirm your password';
    if (confirmPassword != password) return 'Passwords do not match';
    return null;
  }
}