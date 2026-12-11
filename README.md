<div align="center">

# 🧰 Toolkit

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-blue.svg?style=for-the-badge)](https://flutter.dev)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=for-the-badge)](http://makeapullrequest.com)

**A powerful, production-ready repository of reusable Flutter widgets, custom utilities, form validators, design tokens, and architectural helpers designed to supercharge your cross-platform development workflow.**

[🎯 Overview](#-overview) • [✨ Key Modules](#-key-modules--features) • [📚 Module Guides](#-module-documentation) • [📦 Dependencies](#-dependencies) • [🏗️ Architecture](#-architecture) • [🚀 Getting Started](#-getting-started) • [💡 Usage Guide](#-usage-guide) • [🤝 Contributing](#-contributing) • [👤 Author](#-author)

</div>

---

## 🎯 Overview

**Toolkit** is a centralized, highly-scalable GitHub repository engineered to solve the "reinventing the wheel" problem in Flutter development. Whether you are building mobile apps, web dashboards, or desktop software, `toolkit` houses rigorously tested, beautifully crafted, and highly customizable components that you can plug directly into any project.

Our core commitment is **DRY (Don't Repeat Yourself)** principles, clean code standards, and seamless adaptability across Material Design and Cupertino styles.

---

## ✨ Key Modules & Features

### ⚡ Form Validation & Regex Helpers (`core/helper/`)
- **`AppRegex`**: Reusable regex condition checkers evaluating emails, international phone numbers (E.164), Egyptian local numbers (`010`, `011`, `012`, `015`), usernames, and granular password rules (`hasUpperCase`, `hasNumber`, `hasSpecialCharacter`).
- **`Validators`**: Production-ready `TextFormField` validator functions (`validateEmail`, `validatePassword`, `validateConfirmPassword`, `validateEgyptianPhoneNumber`, `validateRequired`, etc.) returning clear user error messages.

### 🎨 Design System & Responsive Spacing (`core/theming/`)
- **`AppSpacing` Utility**: Clean static helper methods (`AppSpacing.verticalSpacing(16)`, `AppSpacing.edgeAll(12)`) replacing verbose `SizedBox` and `EdgeInsets` calls.
- **ScreenUtil Integration**: Automatic pixel-density adaptation scaling for width (`.w`), height (`.h`), radius (`.r`), and font sizes (`.sp`).

### 🧩 Reusable UI Components (`widgets/`)
- Custom buttons, cards, shimmer loaders, and bottom sheets configured for Material 3.

---

## 📚 Module Documentation

To maintain scalability and clarity as the repository expands, detailed documentation is modularized under the [`docs/`](docs/) directory:

| Module Guide | Focus Area & Content |
| :--- | :--- |
| ⚡ [**Core Utilities & Validation Guide**](docs/CORE_UTILITIES.md) | Full API reference for `AppRegex` and `Validators` with `TextFormField` code snippets. |
| 🎨 [**Theming & Spacing Guide**](docs/THEMING.md) | Comprehensive usage of `AppSpacing` and responsive layout adaptation via `flutter_screenutil`. |
| 🧩 [**Widgets Catalog Guide**](docs/WIDGETS.md) | Architectural standards and guidelines for contributing reusable UI components. |

---

## 📦 Dependencies

| Package | Version | Purpose & Description | Installation Command |
| :--- | :---: | :--- | :--- |
| `flutter` | SDK | Core Flutter SDK framework | N/A |
| `material_ui` | `^1.13.0` | Modern Material 3 design primitives and components | `flutter pub add material_ui` |
| `cupertino_icons` | `^2.0.0` | iOS-style Cupertino icon assets | `flutter pub add cupertino_icons` |
| `flutter_screenutil` | `^5.9.3` | Responsive layout adaptation ensuring scaling across device screens | `flutter pub add flutter_screenutil` |

---

## 🏗️ Repository Architecture

`toolkit` follows a clean, modular directory structure:

```text
toolkit/
├── docs/                      # Sub-module documentation guides
│   ├── THEMING.md             # AppSpacing & ScreenUtil reference
│   ├── CORE_UTILITIES.md      # AppRegex & Validators reference
│   └── WIDGETS.md             # Reusable widget specifications
│
├── lib/
│   ├── core/
│   │   ├── helper/            # Form validators (Validators) & regex rules (AppRegex)
│   │   ├── constants/         # App constants & styling metrics
│   │   ├── extensions/        # Context, String, and DateTime extensions
│   │   └── theming/           # AppSpacing utility, colors, and typography tokens
│   │
│   ├── widgets/               # Reusable UI widgets & components
│   │
│   └── main.dart              # Showcase and widget playground application
│
├── test/                      # Package unit and widget test suites
└── pubspec.yaml               # Project dependencies and metadata
```

---

## 🚀 Getting Started

### 📋 Prerequisites
- **Flutter SDK**: `>=3.14.0`
- **Dart SDK**: `^3.14.0`

### 💻 Installation Steps

1. **Clone the repository**:
   ```bash
   git clone https://github.com/ahmed-el-bialy/toolkit.git
   cd toolkit
   ```

2. **Install project dependencies**:
   ```bash
   flutter pub get
   ```

3. **Integrate into another Flutter project**:
   To use components from `toolkit` inside a local Flutter application, reference it in your app's `pubspec.yaml`:
   ```yaml
   dependencies:
     toolkit:
       path: ../path/to/toolkit
   ```

---

## 💡 Usage Guide

### 1. Form Validation Example (`Validators` & `AppRegex`)

```dart
import 'package:flutter/material.dart';
import 'package:toolkit/core/helper/validators.dart';

class LoginFormExample extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  LoginFormExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _emailController,
            decoration: const InputDecoration(labelText: 'Email'),
            validator: Validators.validateEmail,
          ),
          TextFormField(
            controller: _passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password'),
            validator: (val) => Validators.validatePassword(val, minLength: 8),
          ),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                // Form is valid!
              }
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
```

### 2. Responsive Layout Spacing Example (`AppSpacing`)

```dart
import 'package:flutter/material.dart';
import 'package:toolkit/core/theming/app_spacing.dart';

class SpacingDemoScreen extends StatelessWidget {
  const SpacingDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toolkit Spacing Demo')),
      body: Padding(
        padding: AppSpacing.edgeAll(16), // Uniform responsive padding
        child: Column(
          children: [
            const Text('Section Title'),
            AppSpacing.verticalSpacing(16), // Responsive vertical gap
            Row(
              children: [
                const Icon(Icons.check_circle_outline),
                AppSpacing.horizontalSpacing(8), // Responsive horizontal gap
                const Text('Responsive layout item'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 🤝 Contributing

Contributions are always welcome! If you have built a reusable widget or utility that can benefit other developers:

1. Fork the Project (`https://github.com/ahmed-el-bialy/toolkit/fork`)
2. Create your Feature Branch (`git checkout -b feature/AmazingWidget`)
3. Commit your Changes (`git commit -m 'Add some AmazingWidget'`)
4. Push to the Branch (`git push origin feature/AmazingWidget`)
5. Open a Pull Request

---

## 📄 License

Distributed under the **MIT License**. See [LICENSE](LICENSE) for more information.

---

## 👤 Author

<div align="center">

**Ahmed El-Bialy**  
*Flutter & Mobile Application Developer*

[![LinkedIn](https://img.shields.io/badge/LinkedIn-%230077B5.svg?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/ahmedel-bialy/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/ahmed-el-bialy)
[![Email](https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:ah.elbialy.dev@gmail.com)
[![YouTube](https://img.shields.io/badge/YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtube.com/@ahmedel-bialy)

📧 **ah.elbialy.dev@gmail.com** • 📱 **+20 10 2212 1573** • 🌐 [Portfolio](https://ahmedel-bialy.framer.website/)

---

⭐ **Star this repository if you find it helpful!**

</div>
