class MyValidators {
  static String? displayNamevalidator(String? displayName) {
    if (displayName == null || displayName.isEmpty) {
      return 'Ime ne može biti prazno';
    }
    if (displayName.length < 3 || displayName.length > 20) {
      return 'Ime mora imati između 3 i 20 karaktera';
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value!.isEmpty) {
      return 'Unesite email adresu';
    }
    if (!RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b')
        .hasMatch(value)) {
      return 'Unesite ispravnu email adresu';
    }
    return null;
  }

  // Lozinka: najmanje 8 karaktera, jedno veliko slovo, jedan broj
  // i jedan specijalni znak.
  static String? passwordValidator(String? value) {
    if (value!.isEmpty) {
      return 'Unesite lozinku';
    }
    if (value.length < 8) {
      return 'Lozinka mora imati najmanje 8 karaktera';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Lozinka mora sadržati bar jedno veliko slovo';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Lozinka mora sadržati bar jedan broj';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>_\-]').hasMatch(value)) {
      return 'Lozinka mora sadržati bar jedan specijalni znak';
    }
    return null;
  }

  static String? repeatPasswordValidator({String? value, String? password}) {
    if (value != password) {
      return 'Lozinke se ne poklapaju';
    }
    return null;
  }
}
