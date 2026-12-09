<div align="center">

# 🧰 Toolkit

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-blue.svg?style=for-the-badge)](https://flutter.dev)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=for-the-badge)](http://makeapullrequest.com)

**A powerful, production-ready repository of reusable Flutter widgets, custom utilities, UI components, and architectural helpers designed to supercharge your cross-platform development workflow.**

[✨ Features](#-features) • [📚 Module Guides](#-module-documentation) • [📦 Dependencies](#-dependencies) • [🏗️ Architecture](#-architecture) • [🚀 Getting Started](#-getting-started) • [💡 Usage Guide](#-usage-guide) • [🤝 Contributing](#-contributing) • [👤 Author](#-author)

</div>

---

## 🎯 Overview

**Toolkit** is a centralized, highly-scalable GitHub repository engineered to solve the "reinventing the wheel" problem in Flutter development. Whether you are building mobile apps, web dashboards, or desktop software, `toolkit` houses rigorously tested, beautifully crafted, and highly customizable components that you can plug directly into any project.

Our core commitment is **DRY (Don't Repeat Yourself)** principles, clean code standards, and seamless adaptability across Material Design and Cupertino styles.

---

## 📚 Module Documentation

To keep the project clean as it grows, detailed documentation is modularized under the [`docs/`](docs/) directory:

| Module Guide | Description |
| :--- | :--- |
| 🎨 [**Theming & Spacing Guide**](docs/THEMING.md) | Comprehensive usage of `AppSpacing` and responsive layout adaptation via `flutter_screenutil`. |
| 🛠️ [**Core Utilities Guide**](docs/CORE_UTILITIES.md) | Standardized `BuildContext`, `String`, and `DateTime` extensions and helper functions. |
| 🧩 [**Widgets Catalog Guide**](docs/WIDGETS.md) | Component specifications, design tokens, and templates for reusable UI widgets. |

---

## 📦 Dependencies

| Package | Version | Purpose & Description | Installation Command |
| :--- | :---: | :--- | :--- |
| `flutter` | SDK | Core Flutter SDK framework | N/A |
| `material_ui` | `^1.13.0` | Modern Material 3 design primitives and components | `flutter pub add material_ui` |
| `cupertino_icons` | `^2.0.0` | iOS-style Cupertino icon assets | `flutter pub add cupertino_icons` |
| `flutter_screenutil` | `^5.9.3` | Responsive layout adaptation ensuring scaling across device screens | `flutter pub add flutter_screenutil` |

---

## ✨ Features

### 🎨 Design System & Responsive Spacing
- **`AppSpacing` Utility**: Clean static helper methods (`AppSpacing.verticalSpacing(16)`, `AppSpacing.edgeAll(12)`) replacing verbose `SizedBox` and `EdgeInsets` calls.
- **ScreenUtil Integration**: Automatic pixel-density adaptation scaling for width (`.w`), height (`.h`), radius (`.r`), and font sizes (`.sp`).

### 🧩 Reusable UI Components
- **Custom Buttons & Cards**: Polished interactive buttons, glassmorphic cards, and modular layout containers.
- **Loading & Empty States**: Sleek shimmer loaders, animated placeholders, and vector state indicators.
- **Dialogs & Modals**: Reusable bottom sheets, custom alert dialogs, and popup modals.

### 🛠️ Core Utilities & Extensions
- **Context Extensions**: Fast access to media queries, screen dimensions, themes, text styles, and snackbars.
- **String & Date Formatters**: Clean formatters for currency, relative timestamps (`timeago`), and input validators.

---

## 🏗️ Architecture

Toolkit is organized following clean architectural practices and modular folder structures:

```text
toolkit/
├── docs/                      # Sub-module documentation (Theming, Core, Widgets)
│   ├── THEMING.md
│   ├── CORE_UTILITIES.md
│   └── WIDGETS.md
│
├── lib/
│   ├── core/
│   │   ├── constants/         # App constants, API configs, and styling metrics
│   │   ├── extensions/        # BuildContext, String, DateTime, and Number extensions
│   │   ├── helpers/           # Validators, formatters, and global utility functions
│   │   └── theming/           # App spacing (AppSpacing), colors, typography, and themes
│   │
│   ├── widgets/               # Reusable UI components (Buttons, Cards, Inputs, Skeletons)
│   │
│   └── main.dart              # Showcase and widget playground application
│
├── test/                      # Unit and widget test suites
└── pubspec.yaml               # Package dependencies and configurations
```

---

## 🚀 Getting Started

### 📋 Prerequisites
- **Flutter SDK**: `>=3.14.0` (Latest stable channel recommended)
- **Dart SDK**: `^3.14.0`

### 💻 Installation Steps

1. **Clone the repository**:
   ```bash
   git clone https://github.com/ahmed-el-bialy/toolkit.git
   cd toolkit
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Integrate into your project**:
   To use `toolkit` inside another local Flutter project, reference it in your target project's `pubspec.yaml`:
   ```yaml
   dependencies:
     toolkit:
       path: ../path/to/toolkit
   ```

---

## 💡 Usage Guide

### Example: Responsive Spacing with `AppSpacing`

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
        padding: AppSpacing.edgeAll(16), // Scaled uniform padding
        child: Column(
          children: [
            const Text('Top Title'),
            AppSpacing.verticalSpacing(20), // Responsive vertical gap
            Row(
              children: [
                const Icon(Icons.check_circle),
                AppSpacing.horizontalSpacing(8), // Responsive horizontal gap
                const Text('Feature item description'),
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
