# Home Services Mobile App

Flutter implementation of the Arabic Home Services mobile UI exported from:

`C:\Users\kero4\Downloads\Home Services Mobile App UI (1)`

## Included

- Clean Architecture with a feature-first `lib/` structure.
- Arabic RTL support.
- Material Design 3.
- Responsive mobile-first UI with a max-width shell for wider screens.
- Dummy data only.
- Dark and light theme toggle.
- Home, service listing, service details, booking, and profile features.
- Task 3 booking flow from service details to booking confirmation.
- Reusable widgets split by feature and shared `core/widgets`.

## Structure

```text
lib/
├── core/
│   ├── constants/
│   ├── theme/
│   ├── widgets/
│   └── utils/
├── data/
│   └── dummy_data.dart
├── models/
├── features/
│   ├── home/
│   ├── service_listing/
│   ├── service_details/
│   ├── booking/
│   └── profile/
└── main.dart
```

## Task 3 Booking Flow

From the service details screen, tap `احجز الآن` to open the booking screen.

The booking screen includes:

- Selected service summary.
- Date picker.
- Time picker.
- Address / location.
- Additional notes.
- Booking summary.
- Total price.
- Confirm booking button.

## Reverse Engineering Presentation

Presentation-ready research content is available at:

`docs/reverse_engineering_urban_company.md`

## Run

```bash
flutter pub get
flutter run
```

## Verify

```bash
flutter analyze
flutter test
flutter build apk --debug
```

The debug APK is generated at:

`build\app\outputs\flutter-apk\app-debug.apk`
