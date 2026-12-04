# new_app

A new namer app Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Project Structure (MVVM)

```text
lib/
├── main.dart
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   └── theme/
│       └── app_colors.dart
├── models/
│   └── name_idea.dart
├── services/
│   └── name_generator_service.dart
├── view_models/
│   └── namer_view_model.dart
├── views/
│   ├── favorites/
│   │   └── favorites_view.dart
│   ├── home/
│   │   ├── generator_view.dart
│   │   └── home_view.dart
│   └── splash/
│       └── splash_view.dart
└── widgets/
    ├── big_card.dart
    └── custom_button.dart
```