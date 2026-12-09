# 🛠️ Core Utilities & Extensions Guide

The `core/` directory contains helper classes, Dart extensions, network utilities, and validation functions.

---

## 📂 Folder Structure

```text
lib/core/
├── constants/         # Global app constants & configurations
├── extensions/        # Extension methods for BuildContext, String, DateTime, etc.
├── helpers/           # Validators, formatters, and global utility functions
└── theming/           # App spacing, colors, typography, and theme tokens
```

---

## 💡 Key Extension Modules (Planned & Standardized)

### 1. `BuildContext` Extensions
Fast, expressive access to media queries, navigation, and theme properties:

```dart
// Example Usage
context.width;           // MediaQuery.of(context).size.width
context.height;          // MediaQuery.of(context).size.height
context.theme;           // Theme.of(context)
context.textTheme;       // Theme.of(context).textTheme
context.push(Screen());  // Navigator.of(context).push(...)
```

### 2. `String` Extensions
Utility methods for string manipulation, validation, and capitalization:

```dart
"email@domain.com".isValidEmail; // Returns bool
"hello world".capitalize;         // "Hello world"
```

### 3. Date & Currency Helpers
Formatters for relative timestamps and localized currency displays.

---

## 🤝 Contribution Guidelines for Utilities
When adding a new utility method or extension:
1. Place extensions in `lib/core/extensions/`.
2. Add comprehensive unit tests in `test/core/`.
3. Update this documentation file with standard usage examples.
