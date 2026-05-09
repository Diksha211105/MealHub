class Validators {
  static bool isEmail(String value) {
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return emailRegex.hasMatch(value.trim());
  }

  static bool isRequired(String value) => value.trim().isNotEmpty;
}
