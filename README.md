<div align="center">

# 🧰 Toolkit

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-blue.svg?style=for-the-badge)](https://flutter.dev)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=for-the-badge)](http://makeapullrequest.com)

**A growing, open-source repository of practical, reusable Flutter components, design tokens, responsive layout utilities, and architectural templates designed to eliminate boilerplate and accelerate cross-platform mobile & web development.**

[🎯 Overview](#-overview) • [✨ Key Modules](#-key-modules--features) • [📚 Sub-Documentation](#-module-documentation) • [📦 Dependencies](#-dependencies) • [🏗️ Architecture](#-architecture) • [🚀 Getting Started](#-getting-started) • [💡 Usage Guide](#-usage-guide) • [🤝 Contributing](#-contributing) • [👤 Author](#-author)

</div>

---

## 🎯 Overview

**Toolkit** is a open, collaborative GitHub repository created to solve the "reinventing the wheel" problem in Flutter app development. Instead of building massive, opinionated UI frameworks or duplicating layout logic across projects, `toolkit` provides small, reliable, reusable components and design utilities that developers can easily plug into any codebase.

Our core values focus on **DRY (Don't Repeat Yourself)** principles, code clarity, responsive design, and seamless compatibility across Material Design and Cupertino platforms.

---

## ✨ Key Modules & Features

### 🎨 Responsive Spacing & Layout Adaptation
- **`AppSpacing` Utility**: Clean, static helper methods (`AppSpacing.verticalSpacing(16)`, `AppSpacing.edgeAll(12)`) that eliminate verbose `SizedBox` and `EdgeInsets` boilerplates.
- **`flutter_screenutil` Integration**: Fully responsive density-aware scaling for widths (`.w`), heights (`.h`), radii (`.r`), and font metrics (`.sp`) across mobile, tablet, and desktop screens.
- **Sliver Support**: Built-in `sliverVerticalSpacing` for clean, responsive gaps inside `CustomScrollView` and sliver lists.

### 🧩 Reusable UI Foundations & Themes *(Expanding)*
- **Material 3 Tokens**: Centralized color definitions, typography rules, spacing standards, and theme configuration helpers.
- **Modular Component Templates**: Standardized patterns for building production-ready buttons, cards, dialogs, and loaders.

---

## 📚 Module Documentation

To maintain scalability and clarity as the repository expands, detailed documentation is modularized under the [`docs/`](docs/) directory:

| Module Guide | Focus Area & Content |
| :--- | :--- |
| 🎨 [**Theming & Spacing Guide**](docs/THEMING.md) | Complete reference for `AppSpacing` methods and `flutter_screenutil` initialization. |
| 🧩 [**Widgets Catalog Guide**](docs/WIDGETS.md) | Architectural standards and guidelines for contributing reusable UI components. |
| 🛠️ [**Core Utilities Guide**](docs/CORE_UTILITIES.md) | Guidelines for extension methods, formatters, and architectural utilities. |

---

## 📦 Dependencies

| Package | Version | Role in Toolkit | Installation Command |
| :--- | :---: | :--- | :--- |
| `flutter` | SDK | Core Flutter SDK framework | N/A |
| `material_ui` | `^1.13.0` | Modern Material 3 design primitives and styling tokens | `flutter pub add material_ui` |
| `cupertino_icons` | `^2.0.0` | Apple iOS Cupertino icon set for cross-platform widgets | `flutter pub add cupertino_icons` |
| `flutter_screenutil` | `^5.9.3` | Responsive screen and font size adaptation engine | `flutter pub add flutter_screenutil` |

---

## 🏗️ Repository Architecture

`toolkit` follows a clean, modular directory structure:

```text
toolkit/
├── docs/                      # Module-specific documentation guides
│   ├── THEMING.md             # AppSpacing & ScreenUtil reference
│   ├── CORE_UTILITIES.md      # Core guidelines & extensions reference
│   └── WIDGETS.md             # Reusable widget specifications
│
├── lib/
│   ├── core/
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

### Example: Responsive Layout Spacing with `AppSpacing`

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Section Header'),
            AppSpacing.verticalSpacing(16), // Responsive vertical gap
            Row(
              children: [
                const Icon(Icons.check_circle_outline),
                AppSpacing.horizontalSpacing(8), // Responsive horizontal gap
                const Text('Responsive layout component'),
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

Contributions are warmly welcomed! If you have built a reusable widget, helper function, or theme resource that can benefit the Flutter community:

1. Fork the Repository (`https://github.com/ahmed-el-bialy/toolkit/fork`)
2. Create your Feature Branch (`git checkout -b feature/MyNewComponent`)
3. Commit your Changes (`git commit -m 'Add MyNewComponent'`)
4. Push to the Branch (`git push origin feature/MyNewComponent`)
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
