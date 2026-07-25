# Home Services Mobile App

**Arabic RTL Flutter application for booking home services.**  
A modern mobile app experience inspired by a Figma UI design, built with Flutter, Material Design 3, Clean Architecture, and a feature-first folder structure.

The app lets users browse home services, view service details, choose a date and time, add their address and notes, review the booking summary, and confirm a booking using dummy data only.

---

## Preview

| Home | Service Listing |
| --- | --- |
| <img src="screenshots/home.png" width="240" alt="Home screen"> | <img src="screenshots/service-listing.png" width="240" alt="Service listing screen"> |

| Service Details | Booking Flow |
| --- | --- |
| <img src="screenshots/service-details.png" width="240" alt="Service details screen"> | <img src="screenshots/booking.png" width="240" alt="Booking screen"> |

---

## Features

- Arabic RTL interface.
- Material Design 3.
- Dark and light theme toggle.
- Responsive mobile-first layout with max-width handling for wider screens.
- Home screen with hero section, statistics, service categories, promo card, testimonials, and trust grid.
- Service listing screen with search, filter chips, result count, price, rating, duration, and service images.
- Service details screen with image hero, rating summary, included items, availability, reviews, favorite action, and sticky booking CTA.
- Full Task 3 booking flow from service details to booking confirmation.
- Booking screen with selected service summary, date picker, time picker, address/location, additional notes, booking summary, total price, and confirm button.
- Booking confirmation bottom sheet.
- Dummy data only, no backend integration.
- Clean Architecture with feature-first structure.
- Reusable widgets across `core/widgets` and feature-specific widget folders.
- Reverse Engineering presentation content included for Urban Company analysis.

---

## Task 3 Booking Flow

The user journey continues from the Service Details screen:

```text
Home
  -> Service Listing
  -> Service Details
  -> Book Now
  -> Booking Screen
  -> Confirm Booking
  -> Confirmation Bottom Sheet
```

The booking screen includes:

- Selected Service Summary
- Date Picker
- Time Picker
- Address / Location
- Additional Notes
- Booking Summary
- Total Price
- Confirm Booking Button

No backend is used. All data is static dummy data inside:

```text
lib/data/dummy_data.dart
```

---

## Reverse Engineering Presentation

For Part 2, the selected product is:

**Urban Company - Home Services**

Presentation-ready research is included here:

```text
docs/reverse_engineering_urban_company.md
```

It covers:

- Product screenshots sources
- User journey
- Navigation flow
- UI components
- Design decisions
- Strengths
- Weaknesses
- Ideas that inspired this implementation
- Research outcomes
- 5-10 minute presentation script

Copy the content into your own section on the shared Figma board and add your full name.

---

## Tech Stack

| Technology | Purpose |
| --- | --- |
| Flutter | Cross-platform mobile app development |
| Dart | Application logic and UI code |
| Material Design 3 | Design system and UI components |
| Feature-First Architecture | Scalable project organization |
| Dummy Data | Local data without backend integration |
| SVG Assets | Stable local visuals and illustrations |

---

## Project Structure

```text
home_services_app/
│
├── lib/
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_assets.dart
│   │   │   ├── app_colors.dart
│   │   │   ├── app_dimensions.dart
│   │   │   ├── app_radii.dart
│   │   │   ├── app_spacing.dart
│   │   │   ├── app_strings.dart
│   │   │   └── app_text_styles.dart
│   │   │
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   │
│   │   ├── utils/
│   │   │   ├── price_utils.dart
│   │   │   └── responsive.dart
│   │   │
│   │   └── widgets/
│   │       ├── app_buttons.dart
│   │       ├── bottom_nav_bar.dart
│   │       ├── empty_state.dart
│   │       ├── feature_placeholder_screen.dart
│   │       ├── meta_pill.dart
│   │       ├── rating_stars.dart
│   │       ├── search_field.dart
│   │       ├── section_title.dart
│   │       ├── service_visual.dart
│   │       └── testimonial_card.dart
│   │
│   ├── data/
│   │   └── dummy_data.dart
│   │
│   ├── models/
│   │   ├── home_stat.dart
│   │   ├── listing_service.dart
│   │   ├── service_category.dart
│   │   └── testimonial.dart
│   │
│   ├── features/
│   │   ├── home/
│   │   ├── service_listing/
│   │   ├── service_details/
│   │   ├── booking/
│   │   └── profile/
│   │
│   └── main.dart
│
├── assets/
│   ├── icons/
│   └── images/
│
├── docs/
│   └── reverse_engineering_urban_company.md
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
└── README.md
```

---

## Main Screens

### Home

Includes:

- App logo and location
- Theme toggle
- Hero booking card
- Stats bar
- Service category carousel
- Promo card
- Customer reviews
- Trust grid
- Bottom navigation

### Service Listing

Includes:

- Search bar
- Filter chips
- Result count
- Service cards
- Service image
- Rating
- Price
- Duration
- Availability

### Service Details

Includes:

- Hero image
- Rating and reviews
- Price and duration
- Service description
- Included items
- Availability
- Customer reviews
- Sticky `Book Now` button

### Booking

Includes:

- Selected service summary
- Date picker
- Time picker
- Address / location field
- Additional notes field
- Booking summary
- Total price
- Confirm booking action

### Profile and Bookings

Prepared as feature modules and ready for future backend integration.

---

## Getting Started

### 1. Clone the repository

```bash
git clone <your-github-repository-url>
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

## Verification

Run these commands before submission:

```bash
flutter analyze
flutter test
flutter build apk --debug
```

The generated debug APK will be located at:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

---

## Customization Guide

Most design values are centralized inside `core/constants`.

| File | Purpose |
| --- | --- |
| `app_colors.dart` | App colors, gradients, and palette |
| `app_text_styles.dart` | Text styles and font configuration |
| `app_spacing.dart` | Spacing scale |
| `app_radii.dart` | Border radius scale |
| `app_dimensions.dart` | Reusable dimensions |
| `app_strings.dart` | Shared app strings |
| `dummy_data.dart` | Services, categories, reviews, and static app content |

To add a new service:

1. Open `lib/data/dummy_data.dart`
2. Add a new `ListingService`
3. Add image asset path or service visual data
4. The listing and details screens will use it automatically

---

## Deliverables Checklist

- GitHub Repository
- Preview video or screenshots
- Updated README
- Debug APK
- Reverse Engineering Figma board section
- Urban Company research content copied to the shared board
- Full name written clearly on the board section

---

## Notes

- This project uses dummy data only.
- No backend, authentication, or payment integration is included.
- The architecture is prepared so backend integration can be added later without rewriting the UI.
- The booking confirmation is local and shown through a bottom sheet.

---

## Developer

Built as part of the Eduzah Flutter Internship tasks.

Project focus:

- Clean code
- Strong UI structure
- Reusable widgets
- RTL support
- Responsive design
- Practical booking journey
