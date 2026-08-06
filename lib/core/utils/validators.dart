class Validators {

  static String? requiredField(
      String? value,
      ) {

    if (value == null ||
        value.isEmpty) {

      return 'Required field';
    }

    return null;
  }

  static String? email(
      String? value,
      ) {

    if (value == null ||
        !value.contains('@')) {

      return 'Invalid email';
    }

    return null;
  }
}