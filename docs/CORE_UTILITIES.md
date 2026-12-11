# 🛠️ Core Utilities & Form Validation Guide

The `lib/core/helper/` directory contains production-ready validation utilities and regular expression patterns designed for Flutter applications.

---

## 📂 Module Structure

```text
lib/core/helper/
├── app_regex.dart        # Pure regular expression condition checkers (bool)
└── validators.dart       # TextFormField validators returning user-friendly error messages (String?)
```

---

## 🔍 `AppRegex` Utility Class

Located at [`lib/core/helper/app_regex.dart`](../lib/core/helper/app_regex.dart), `AppRegex` provides static methods that evaluate input strings directly against robust regular expression contracts without modifying or trimming input.

### API Reference

| Method | Signature | Return Type | Description |
| :--- | :--- | :---: | :--- |
| `isEmailValid` | `String email` | `bool` | Checks standard email format (prevents consecutive dots, requires valid domain & TLD). |
| `isPhoneNumberValid` | `String phoneNumber` | `bool` | Validates E.164 international phone numbers (8–15 digits, optional leading `+`). |
| `isEgyptianPhoneNumberValid` | `String phoneNumber` | `bool` | Validates local 11-digit Egyptian mobile numbers starting with `010`, `011`, `012`, or `015`. |
| `isUsernameValid` | `String username` | `bool` | Validates handles (3–20 characters: English letters, numbers, and `_`). |
| `isPasswordValid` | `String password, {int minLength = 8}` | `bool` | Checks if password satisfies min length, uppercase, lowercase, number, and special character rules. |
| `hasMinLength` | `String value, {int minLength = 8}` | `bool` | Checks if string meets minimum character length requirement. |
| `hasUpperCase` | `String value` | `bool` | Checks if string contains at least one uppercase letter (`A-Z`). |
| `hasLowerCase` | `String value` | `bool` | Checks if string contains at least one lowercase letter (`a-z`). |
| `hasNumber` | `String value` | `bool` | Checks if string contains at least one digit (`0-9`). |
| `hasSpecialCharacter` | `String value` | `bool` | Checks if string contains at least one special character (`[^A-Za-z0-9\s]`). |

---

## ⚡ `Validators` Class

Located at [`lib/core/helper/validators.dart`](../lib/core/helper/validators.dart), `Validators` provides static helper functions matching Flutter's `FormFieldValidator<String>` signature (`String? Function(String?)`).

### API Reference & Code Examples

#### 1. Required Field Validation
Checks that string input is not `null` or whitespace-only.

```dart
TextFormField(
  validator: (val) => Validators.validateRequired(val, fieldName: 'Full name'),
);
```

#### 2. Email Validation
Validates presence and email format after trimming leading/trailing whitespace.

```dart
TextFormField(
  keyboardType: TextInputType.emailAddress,
  validator: Validators.validateEmail,
);
```

#### 3. Password & Confirm Password Validation
Evaluates password requirements step-by-step and returns the exact missing condition message (min length, uppercase, lowercase, digit, special character).

```dart
// New Password Field
TextFormField(
  obscureText: true,
  validator: (val) => Validators.validatePassword(val, minLength: 8),
);

// Confirm Password Field
TextFormField(
  obscureText: true,
  validator: (val) => Validators.validateConfirmPassword(
    val,
    password: _passwordController.text,
  ),
);
```

#### 4. Phone Number Validation
Provides specialized checkers for international or regional Egyptian phone numbers.

```dart
// E.164 International Phone Number
TextFormField(
  keyboardType: TextInputType.phone,
  validator: Validators.validatePhoneNumber,
);

// Local 11-digit Egyptian Phone Number (010, 011, 012, 015)
TextFormField(
  keyboardType: TextInputType.phone,
  validator: Validators.validateEgyptianPhoneNumber,
);
```

#### 5. Username & Minimum Length Validation
```dart
// Username Handle (3-20 characters: letters, numbers, underscores)
TextFormField(
  validator: Validators.validateUsername,
);

// Minimum Length Check (e.g. Bio or Address)
TextFormField(
  validator: (val) => Validators.validateMinLength(val, minLength: 10, fieldName: 'Bio'),
);
```
