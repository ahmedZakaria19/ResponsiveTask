# BMI Calculator (responsive_design)

A clean, dark-themed **BMI Calculator** built with **Flutter**, featuring full **Arabic & English localization** (including RTL/LTR layout switching) using `easy_localization`.

## Features

- **Gender Selection**: Toggle between Male and Female with highlighted active state.
- **Height Slider**: Adjust height smoothly between `100 cm` and `250 cm`.
- **Weight & Age Counters**: Increment/decrement controls with minimum value guard (`> 1`).
- **Accurate BMI Calculation**: Calculates BMI (`weight / (height / 100)²`) and displays the result rounded to 1 decimal place.
- **Color-Coded Categories & Advice**:
  - **Underweight** (`< 18.5`) — Amber
  - **Normal** (`18.5 – 24.9`) — Green
  - **Overweight** (`25 – 29.9`) — Red
  - **Obese** (`≥ 30`) — Red
- **Multi-Language Support (EN / AR)**: Instant language switching from the AppBar translate button with automatic RTL/LTR adaptation.
- **Scrollable Safe Layout**: Uses `SafeArea` and `SingleChildScrollView` for consistent rendering across screen sizes.

## Screenshots

### English (LTR)

| Home Screen | Result Screen |
| :---: | :---: |
| ![Home Screen (EN)](screenshots/home%20screen.png) | ![Result Screen (EN)](screenshots/result_screen.png) |

### Arabic (RTL)

| الصفحة الرئيسية | صفحة النتيجة |
| :---: | :---: |
| ![الصفحة الرئيسية (AR)](screenshots/الصفحه%20الرئيسيه.png) | ![صفحة النتيجة (AR)](screenshots/صفحه%20النتيجه.png) |

## Project Structure

```text
├── assets/
│   └── translations/
│       ├── ar.json          # Arabic translations
│       └── en.json          # English translations
├── lib/
│   ├── main.dart            # App entry point & EasyLocalization setup
│   ├── home_screen.dart     # Input UI (SexCard, height slider, CounterCard)
│   ├── result_screen.dart   # BMI result & recommendation screen
│   └── bmi_calculator.dart  # BMI formula, category, color & description logic
├── screenshots/             # App screenshots (EN & AR)
└── pubspec.yaml             # Dependencies & asset configuration
```

## Dependencies

- [easy_localization](https://pub.dev/packages/easy_localization) (`^3.0.8`) — Localization & RTL/LTR support
- [cupertino_icons](https://pub.dev/packages/cupertino_icons) (`^1.0.8`)

## Getting Started

1. Clone the repository and open the project folder.
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

> **Windows Note:** If your project and Flutter Pub Cache are on different drives (e.g., `D:` and `C:`), `android/gradle.properties` includes `kotlin.incremental=false` to avoid Kotlin incremental cache errors during Android builds.
