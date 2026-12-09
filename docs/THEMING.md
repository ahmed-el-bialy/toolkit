# 🎨 Theming & Spacing Guide

The `toolkit` theming module provides a streamlined, responsive design architecture powered by `flutter_screenutil` and the `AppSpacing` utility class.

---

## 📱 Responsive Adaptation with ScreenUtil

`toolkit` uses [`flutter_screenutil`](https://pub.dev/packages/flutter_screenutil) to ensure all dimensions, fonts, and paddings scale seamlessly across different device screen sizes (mobile, tablet, and desktop).

### Installation & Command

```bash
flutter pub add flutter_screenutil
```

### Initializing ScreenUtil

Ensure `ScreenUtilInit` wraps your `MaterialApp` in `lib/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Standard design width & height
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Toolkit Showcase',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: child,
        );
      },
      child: const HomeScreen(),
    );
  }
}
```

---

## 📐 `AppSpacing` Utility Class

Located at [`lib/core/theming/app_spacing.dart`](../lib/core/theming/app_spacing.dart), the `AppSpacing` abstract class simplifies responsive spacing and padding across your entire Flutter application.

### API Reference

| Method Signature | Return Type | Description |
| :--- | :--- | :--- |
| `AppSpacing.verticalSpacing(double height)` | `SizedBox` | Creates a vertical gap scaled with `.h` |
| `AppSpacing.horizontalSpacing(double width)` | `SizedBox` | Creates a horizontal gap scaled with `.w` |
| `AppSpacing.sliverVerticalSpacing(double height)` | `SliverToBoxAdapter` | Creates a vertical gap inside `CustomScrollView` or slivers |
| `AppSpacing.edgeAll(double value)` | `EdgeInsets` | Uniform padding scaled with radius `.r` |
| `AppSpacing.edgeHorizontal(double value)` | `EdgeInsets` | Horizontal-only padding scaled with `.w` |
| `AppSpacing.edgeVertical(double value)` | `EdgeInsets` | Vertical-only padding scaled with `.h` |
| `AppSpacing.edgeSymmetric({double horizontal, double vertical})` | `EdgeInsets` | Symmetric horizontal and vertical padding |
| `AppSpacing.edgeOnly({double left, double top, double right, double bottom})` | `EdgeInsets` | Precise directional padding |

---

## 💻 Code Examples

### 1. Vertical & Horizontal Spacing in Layouts

```dart
import 'package:flutter/material.dart';
import 'package:toolkit/core/theming/app_spacing.dart';

class SpacingExampleWidget extends StatelessWidget {
  const SpacingExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.edgeAll(16),
      child: Column(
        children: [
          const Text('First Item'),
          AppSpacing.verticalSpacing(16), // Responsive vertical gap
          Row(
            children: [
              const Icon(Icons.star),
              AppSpacing.horizontalSpacing(8), // Responsive horizontal gap
              const Text('Starred Item'),
            ],
          ),
        ],
      ),
    );
  }
}
```

### 2. CustomScrollView & Slivers

```dart
import 'package:flutter/material.dart';
import 'package:toolkit/core/theming/app_spacing.dart';

class SliverExampleWidget extends StatelessWidget {
  const SliverExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: Text('Header')),
        AppSpacing.sliverVerticalSpacing(24), // Responsive sliver gap
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => ListTile(title: Text('Item $index')),
            childCount: 10,
          ),
        ),
      ],
    );
  }
}
```
