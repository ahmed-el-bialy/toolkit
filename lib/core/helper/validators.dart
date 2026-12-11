import 'app_regex.dart';

/// A practical collection of form field validators for Flutter's [TextFormField].
///
/// Reuses [AppRegex] rules to return user-friendly error messages (`String?`),
/// or `null` when the input is valid.
class Validators {
  Validators._();

  // ===========================================================================
  // 1. REQUIRED FIELD
  // ===========================================================================

  /// Checks that [value] is not null or empty (ignores whitespace-only input).
  ///
  /// Usage: Any mandatory text field (e.g., Name, Title, Address).
  /// ```dart
  /// validator: (val) => Validators.validateRequired(val, fieldName: 'Full name'),
  /// ```
  static String? validateRequired(
    String? value, {
    String fieldName = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // ===========================================================================
  // 2. EMAIL
  // ===========================================================================

  /// Validates that [value] is not empty and follows a valid email format.
  /// Trims leading/trailing spaces before checking format.
  ///
  /// Usage: Login, Sign Up, and Forgot Password forms.
  static String? validateEmail(String? value) {
    final requiredError = validateRequired(value, fieldName: 'Email');
    if (requiredError != null) return requiredError;

    if (!AppRegex.isEmailValid(value!.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  // ===========================================================================
  // 3. PASSWORD & CONFIRM PASSWORD
  // ===========================================================================

  /// Validates password step-by-step and returns the exact missing requirement.
  /// Does NOT trim spaces so intentional spaces in passwords are respected.
  ///
  /// Rules checked in order:
  /// 1. Not empty
  /// 2. Minimum length (default: 8)
  /// 3. At least 1 uppercase letter (`A-Z`)
  /// 4. At least 1 lowercase letter (`a-z`)
  /// 5. At least 1 number (`0-9`)
  /// 6. At least 1 special character (e.g., `@`, `#`, `$`)
  ///
  /// Usage: Sign Up and Reset Password fields.
  static String? validatePassword(String? value, {int minLength = 8}) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!AppRegex.hasMinLength(value, minLength: minLength)) {
      return 'Password must be at least $minLength characters';
    }
    if (!AppRegex.hasUpperCase(value)) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!AppRegex.hasLowerCase(value)) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!AppRegex.hasNumber(value)) {
      return 'Password must contain at least one number';
    }
    if (!AppRegex.hasSpecialCharacter(value)) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  /// Validates that [value] is not empty and matches [password] exactly.
  ///
  /// Usage: Confirm Password field in Sign Up / Reset Password forms.
  /// ```dart
  /// validator: (val) => Validators.validateConfirmPassword(
  ///   val,
  ///   password: _passwordController.text,
  /// ),
  /// ```
  static String? validateConfirmPassword(
    String? value, {
    required String password,
  }) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  // ===========================================================================
  // 4. PHONE NUMBERS
  // ===========================================================================

  /// Validates international phone numbers (8–15 digits, optional leading `+`).
  ///
  /// Usage: Forms with a country code picker or global user base.
  static String? validatePhoneNumber(String? value) {
    final requiredError = validateRequired(value, fieldName: 'Phone number');
    if (requiredError != null) return requiredError;

    if (!AppRegex.isPhoneNumberValid(value!.trim())) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  /// Validates local 11-digit Egyptian mobile numbers (`010`, `011`, `012`, `015`).
  ///
  /// Usage: Local Egyptian apps (delivery, booking, e-commerce).
  static String? validateEgyptianPhoneNumber(String? value) {
    final requiredError = validateRequired(value, fieldName: 'Phone number');
    if (requiredError != null) return requiredError;

    if (!AppRegex.isEgyptianPhoneNumberValid(value!.trim())) {
      return 'Please enter a valid Egyptian phone number';
    }
    return null;
  }

  // ===========================================================================
  // 5. USERNAME & LENGTH
  // ===========================================================================

  /// Validates usernames (3–20 characters: English letters, numbers, underscores).
  ///
  /// Usage: Registration and profile handle fields.
  static String? validateUsername(String? value) {
    final requiredError = validateRequired(value, fieldName: 'Username');
    if (requiredError != null) return requiredError;

    if (!AppRegex.isUsernameValid(value!.trim())) {
      return 'Username must be 3-20 characters (letters, numbers, and underscores only)';
    }
    return null;
  }

  /// Validates that [value] is not empty and meets [minLength].
  ///
  /// Usage: Bio, descriptions, notes, or custom text inputs.
  static String? validateMinLength(
    String? value, {
    required int minLength,
    String fieldName = 'This field',
  }) {
    final requiredError = validateRequired(value, fieldName: fieldName);
    if (requiredError != null) return requiredError;

    if (!AppRegex.hasMinLength(value!, minLength: minLength)) {
      return '$fieldName must be at least $minLength characters';
    }
    return null;
  }
}
