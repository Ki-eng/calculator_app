
# Flutter Calculator App

A simple, responsive calculator application built with Flutter and Dart using Material 3 (`StatefulWidget` and `setState()`), organized with a clean folder structure and unit/widget tests.

## Features

- **Basic Operations:** Addition (`+`), subtraction (`−`), multiplication (`×`), and division (`÷`) with operator precedence.
- **Number & Input Controls:** Digits `0–9`, decimal point support (one decimal point per operand), percentage (`%`), sign toggle (`+/−`), backspace/delete (`⌫`), clear (`C`), and equals (`=`).
- **Display & Copy:** Live expression, evaluation preview, formatted result display, error display (including division by zero), and result copying.
- **History & Theme:** Calculation history view with item removal/clear/reuse, plus Light Mode and Dark Mode switching.
- **Responsive Layout:** Adapts display and button grid sizing across phone and tablet screen sizes.

## Project Structure

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   └── theme/
│       └── app_theme.dart
├── logic/
│   └── calculator_logic.dart
├── models/
│   └── calculation_history.dart
└── ui/
    ├── screens/
    │   └── calculator_screen.dart
    └── widgets/
        ├── calculator_button.dart
        └── calculator_display.dart
test/
├── calculator_logic_test.dart
└── calculator_widget_test.dart

```

## Prerequisites

* **Flutter SDK** and **Dart SDK** installed and added to your `PATH`
* An editor or IDE (such as VS Code or Android Studio) with Flutter/Dart plugins
* A connected physical device, emulator/simulator, or desktop/web target

## Project Setup & Running Instructions

1. **Clone the repository**
```bash
git clone <your-repository-url>
cd <your-repository-folder>

```


2. **Verify your Flutter environment**
```bash
flutter doctor

```


3. **Install dependencies**
```bash
flutter pub get

```


4. **Run the application**
```bash
flutter run

```


To run on a specific device or platform, list available targets and pass `-d`:
```bash
flutter devices
flutter run -d <device-id>

```


5. **Run unit and widget tests**
```bash
flutter test

```


