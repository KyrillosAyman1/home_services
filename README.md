# Home Services Mobile App

**A modern Arabic RTL Flutter app for discovering and booking home services.**  
Built by **Kyrillos Ayman** with Flutter, Dart, Material Design 3, and a clean feature-first architecture.

The app provides a complete mobile booking experience: users can browse services, search and filter results, view detailed service information, choose a date and time, add their address and notes, review the total price, and confirm a booking.

---

## Preview

| Home | Service Listing |
| --- | --- |
| <img src="screenshots/home.png" width="240" alt="Home screen"> | <img src="screenshots/service-listing.png" width="240" alt="Service listing screen"> |

| Service Details | Booking |
| --- | --- |
| <img src="screenshots/service-details.png" width="240" alt="Service details screen"> | <img src="screenshots/booking.png" width="240" alt="Booking screen"> |

---

## Features

- Arabic RTL interface.
- Material Design 3 UI.
- Dark and light theme support.
- Responsive mobile-first layout.
- Home screen with hero section, stats, services, promo card, testimonials, and trust points.
- Service listing with search, filter chips, price, rating, duration, availability, and service images.
- Service details screen with image hero, description, included items, reviews, favorite action, and sticky booking button.
- Full booking flow with service summary, date picker, time picker, address, notes, price summary, and confirmation action.
- Local dummy data only.
- Clean feature-first folder structure.
- Reusable shared widgets.
- Local assets for stable visuals.

---

## User Journey

```text
Home
  -> Service Listing
  -> Service Details
  -> Booking
  -> Confirm Booking
```

The booking screen includes:

- Selected service summary
- Date picker
- Time picker
- Address / location
- Additional notes
- Booking summary
- Total price
- Confirm booking button

---

## Tech Stack

| Technology | Purpose |
| --- | --- |
| Flutter | Cross-platform app development |
| Dart | App logic and UI code |
| Material Design 3 | UI system and components |
| Feature-First Architecture | Clean and scalable structure |
| SVG / Image Assets | Local visuals and illustrations |
| Dummy Data | Static app content without backend |

---

## Project Structure

```text
home_services_app/
|
|-- lib/
|   |-- core/
|   |   |-- constants/
|   |   |   |-- app_assets.dart
|   |   |   |-- app_colors.dart
|   |   |   |-- app_dimensions.dart
|   |   |   |-- app_radii.dart
|   |   |   |-- app_spacing.dart
|   |   |   |-- app_strings.dart
|   |   |   `-- app_text_styles.dart
|   |   |
|   |   |-- theme/
|   |   |   `-- app_theme.dart
|   |   |
|   |   |-- utils/
|   |   |   |-- price_utils.dart
|   |   |   `-- responsive.dart
|   |   |
|   |   `-- widgets/
|   |       |-- app_buttons.dart
|   |       |-- bottom_nav_bar.dart
|   |       |-- empty_state.dart
|   |       |-- feature_placeholder_screen.dart
|   |       |-- meta_pill.dart
|   |       |-- rating_stars.dart
|   |       |-- search_field.dart
|   |       |-- section_title.dart
|   |       |-- service_visual.dart
|   |       `-- testimonial_card.dart
|   |
|   |-- data/
|   |   `-- dummy_data.dart
|   |
|   |-- models/
|   |   |-- home_stat.dart
|   |   |-- listing_service.dart
|   |   |-- service_category.dart
|   |   `-- testimonial.dart
|   |
|   |-- features/
|   |   |-- home/
|   |   |-- service_listing/
|   |   |-- service_details/
|   |   |-- booking/
|   |   `-- profile/
|   |
|   `-- main.dart
|
|-- assets/
|   |-- icons/
|   `-- images/
|
|-- screenshots/
|   |-- home.png
|   |-- service-listing.png
|   |-- service-details.png
|   `-- booking.png
|
|-- test/
|   `-- widget_test.dart
|
|-- pubspec.yaml
`-- README.md
```

---

## Main Screens

### Home

- App brand and location
- Theme toggle
- Hero booking card
- Stats bar
- Service categories
- Promo card
- Customer testimonials
- Trust grid
- Bottom navigation

### Service Listing

- Search field
- Filter chips
- Result count
- Service cards
- Images, ratings, prices, duration, and availability

### Service Details

- Service image hero
- Rating and reviews
- Price and duration
- Service description
- Included items
- Customer reviews
- Sticky `Book Now` CTA

### Booking

- Selected service summary
- Date selection
- Time selection
- Address / location input
- Additional notes input
- Booking summary
- Total price
- Confirmation action

---

## Getting Started

### 1. Clone the repository

```bash
git clone <your-repository-url>
cd home_services_app
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run the app

```bash
flutter run
```

---

## Build

Create a debug APK:

```bash
flutter build apk --debug
```

APK output:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

---

## Quality Checks

```bash
flutter analyze
flutter test
```

---

## Customization

Most design values are centralized in `lib/core/constants`.

| File | Purpose |
| --- | --- |
| `app_colors.dart` | Colors, gradients, and palettes |
| `app_text_styles.dart` | Typography |
| `app_spacing.dart` | Spacing scale |
| `app_radii.dart` | Border radius scale |
| `app_dimensions.dart` | Shared dimensions |
| `app_strings.dart` | Shared text |
| `dummy_data.dart` | Services, categories, reviews, and app content |

To add a new service:

1. Open `lib/data/dummy_data.dart`
2. Add a new `ListingService`
3. Add the image asset path
4. The listing, details, and booking screens will use it automatically

---

## Notes

- This app currently uses dummy data only.
- No backend, payment, or authentication integration is included.
- The architecture is prepared for future API integration.
- The UI is designed for Arabic users with RTL layout support.

---

## Author

**Kyrillos Ayman**

Flutter Developer
