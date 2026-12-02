
```markdown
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


6. **Analyze code for lints and static issues**
```bash
flutter analyze

```



```

<ElicitationsGroup message="What would you like to do next for your GitHub repository?">
  <Elicitation label="Add a .gitignore for Flutter projects" query="Provide a clean Flutter .gitignore file for this GitHub repository."/>
  <Elicitation label="Add a GitHub Actions CI workflow for tests" query="Create a GitHub Actions workflow that runs flutter analyze and flutter test on pushes and pull requests."/>
  <Elicitation label="Write a concise project summary for submission" query="Write a short project submission summary covering architecture, features, and testing for this calculator app."/>
</ElicitationsGroup>

<FollowUp label="Want me to tailor the README with screenshots or a specific package name?" query="Update the README with a specific package name, build instructions, or screenshot section."/>

```