# Example

This example demonstrates `domain_aim` in a single-file Dart program: a personal-business-card appraiser grades the `com` ending and lists the suitable endings by grade.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
