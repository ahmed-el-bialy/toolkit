# 🧩 Reusable UI Components & Widgets Guide

The `lib/widgets/` directory houses production-ready, highly customizable UI widgets designed for reuse across multiple Flutter applications.

---

## 📂 Component Categories

```text
lib/widgets/
├── buttons/           # Custom interactive buttons & icon actions
├── cards/             # Glassmorphic, elevated, and flat cards
├── dialogs/           # Bottom sheets, alert dialogs, and toast modals
├── inputs/            # Custom text fields, dropdowns, and search bars
└── skeletons/         # Shimmer loading placeholders & empty states
```

---

## 📐 Component Guidelines

All widgets contributed to `toolkit` must adhere to the following standards:

1. **Material 3 Compatible**: Use `Theme.of(context)` design tokens for colors, typography, and elevations.
2. **Responsive by Default**: Utilize `AppSpacing` and `flutter_screenutil` dimensions (`.w`, `.h`, `.r`, `.sp`).
3. **Accessibility Ready**: Ensure proper semantic properties and touch target sizes (minimum `48x48dp`).
4. **Zero Unnecessary State**: Prefer `StatelessWidget` unless internal animation/interaction state is required.

---

## 💻 Example Widget Registration Template

```dart
import 'package:flutter/material.dart';
import 'package:toolkit/core/theming/app_spacing.dart';

/// A custom responsive primary button component.
class AppPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  const AppPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          padding: AppSpacing.edgeVertical(14),
        ),
        child: isLoading
            ? const CircularProgressIndicator.adaptive()
            : Text(text),
      ),
    );
  }
}
```
