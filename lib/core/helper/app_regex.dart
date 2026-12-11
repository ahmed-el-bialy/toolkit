/// Reusable regular expressions for common Flutter form validations.
///
/// Evaluates the exact input string without trimming or modifying it.
class AppRegex {
  AppRegex._();

  static final RegExp _emailRegex = RegExp(
    r"^(?!.*\.\.)[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+"
    r"(?:\.[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+)*@"
    r"[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?"
    r"(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)+$",
  );

  static final RegExp _phoneNumberRegex = RegExp(r'^\+?[1-9]\d{7,14}$');
  static final RegExp _egyptianPhoneNumberRegex = RegExp(r'^01[0125]\d{8}$');
  static final RegExp _usernameRegex = RegExp(r'^[a-zA-Z0-9_]{3,20}$');

  static final RegExp _uppercaseRegex = RegExp(r'[A-Z]');
  static final RegExp _lowercaseRegex = RegExp(r'[a-z]');
  static final RegExp _numberRegex = RegExp(r'\d');
  static final RegExp _specialCharacterRegex = RegExp(r'[^A-Za-z0-9\s]');

  /// Checks standard email format (prevents consecutive dots, requires a valid TLD).
  static bool isEmailValid(String email) => _emailRegex.hasMatch(email);

  /// Checks international E.164 phone format (8–15 digits, optional leading `+`).
  static bool isPhoneNumberValid(String phoneNumber) =>
      _phoneNumberRegex.hasMatch(phoneNumber);

  /// Checks local Egyptian mobile numbers (11 digits starting with `010`, `011`, `012`, or `015`).
  static bool isEgyptianPhoneNumberValid(String phoneNumber) =>
      _egyptianPhoneNumberRegex.hasMatch(phoneNumber);

  /// Checks usernames (3–20 chars: English letters, numbers, and underscores).
  static bool isUsernameValid(String username) =>
      _usernameRegex.hasMatch(username);

  /// Checks if [password] meets all rules: [minLength], uppercase, lowercase, number, and special char.
  static bool isPasswordValid(String password, {int minLength = 8}) {
    return hasMinLength(password, minLength: minLength) &&
        hasUpperCase(password) &&
        hasLowerCase(password) &&
        hasNumber(password) &&
        hasSpecialCharacter(password);
  }

  /// Individual password checks — useful for real-time UI requirement indicators.
  static bool hasMinLength(String value, {int minLength = 8}) =>
      value.length >= minLength;

  static bool hasUpperCase(String value) => _uppercaseRegex.hasMatch(value);

  static bool hasLowerCase(String value) => _lowercaseRegex.hasMatch(value);

  static bool hasNumber(String value) => _numberRegex.hasMatch(value);

  static bool hasSpecialCharacter(String value) =>
      _specialCharacterRegex.hasMatch(value);
}
