class Validators {
  static String? required(String value, String label) {
    if (value.trim().isEmpty) return '$label je obavezno polje';
    return null;
  }

  static String? email(String value) {
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(value.trim())) return 'Unesi ispravan email';
    return null;
  }

  static String? password(String value) {
    if (value.length < 8) return 'Lozinka mora imati bar 8 karaktera';
    if (!value.contains(RegExp(r'[A-Z]'))) return 'Dodaj bar jedno veliko slovo';
    if (!value.contains(RegExp(r'[0-9]'))) return 'Dodaj bar jedan broj';
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-]'))) {
      return 'Dodaj bar jedan specijalan karakter';
    }
    return null;
  }

  static String? confirmPassword(String value, String original) {
    if (value != original) return 'Lozinke se ne poklapaju';
    return null;
  }
}