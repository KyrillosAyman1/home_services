# Home Services App

Flutter implementation for the internship Home Screen task.

## Features

- Modern Material 3 mobile home screen
- Hero section with heading, description, two CTA buttons, and custom illustration
- Horizontally scrolling service cards
- Horizontally scrolling customer feedback cards
- Material 3 bottom navigation bar
- Reusable widgets and clean folder structure
- Dummy local data only, no backend
- Responsive layout for different mobile widths

## Project Structure

```text
lib/
  main.dart
  src/
    app.dart
    data/
      home_dummy_data.dart
    models/
      service_item.dart
      testimonial.dart
    screens/
      home_screen.dart
    theme/
      app_theme.dart
    widgets/
      hero_section.dart
      home_service_illustration.dart
      horizontal_card_list.dart
      rating_stars.dart
      section_header.dart
      service_card.dart
      testimonial_card.dart
```

## Run

```bash
flutter pub get
flutter run
```

## Verify

```bash
flutter analyze
flutter test
```
