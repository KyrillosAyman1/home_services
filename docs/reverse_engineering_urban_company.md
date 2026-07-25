# Reverse Engineering Presentation - Urban Company

Prepared for Task 3. Copy this content into your own section on the shared Figma board and add your full name.

## Main Example

**App:** Urban Company: Home Services / InstaHelp & more  
**Category:** Home Services marketplace  
**Why this app:** It solves the same core problem as our app: discover a home service, compare options, choose a time and address, then confirm a booking.

## Product Screenshots

Use screenshots from these official/product pages:

- App Store: https://apps.apple.com/us/app/urban-company-home-services/id1032480595
- Google Play: https://play.google.com/store/apps/details?id=com.urbanclap.urbanclap
- Official website: https://www.urbancompany.com/app/home

Recommended screenshot labels for the Figma board:

1. Home / service categories
2. Service listing
3. Service details
4. Date and time selection
5. Booking confirmation / cart

## User Journey

1. User opens the app and sees location-aware service categories.
2. User selects a category such as cleaning, repairs, beauty, or appliance service.
3. User browses service packages and compares rating, price, duration, and inclusions.
4. User opens service details to understand what is included.
5. User selects date, time, address, and optional notes.
6. User reviews the booking summary and total price.
7. User confirms the booking and tracks the upcoming service.

## Navigation Flow

```text
Splash / Location
        ↓
Home
        ↓
Category / Service Listing
        ↓
Service Details
        ↓
Booking Form
        ↓
Booking Summary / Payment
        ↓
Booking Confirmed / Tracking
```

## UI Components

- Location selector
- Search field
- Service category grid
- Service cards with image, rating, duration, and price
- Offer banners
- Details page with included items
- Date and time picker
- Address field
- Notes field
- Sticky bottom CTA
- Booking summary card
- Rating and review components

## Design Decisions

- The app prioritizes quick decision-making with visible categories and service cards.
- Ratings and review counts build trust before the user reaches checkout.
- Sticky CTA buttons reduce friction and keep the next action visible.
- The booking journey is broken into small decisions: service, time, address, summary.
- Images are used to make services easier to recognize.
- Price and time information is repeated in key places to reduce uncertainty.

## Strengths

- Clear service discovery.
- Strong trust signals through ratings, reviews, and professional positioning.
- Fast path from service details to booking.
- Strong use of cards, icons, and sticky actions.
- Good marketplace structure for many unrelated service categories.

## Weaknesses

- The number of categories can feel dense for first-time users.
- Some booking flows may feel long if the service has many add-ons.
- Location and availability requirements can add friction.
- Heavy use of promotions can distract from primary tasks.

## Ideas That Inspired Our Implementation

- Use service images instead of plain placeholders.
- Keep rating, price, and duration visible on service cards.
- Add a sticky booking CTA on the service details screen.
- Split booking into date picker, time picker, address, notes, and summary.
- Add a clear total price before confirmation.

## Research Outcomes

### What did I learn?

Successful home services apps reduce uncertainty. They show price, duration, ratings, availability, and what is included before asking the user to confirm.

### Which ideas would I adopt?

- Strong service cards with photos.
- Sticky booking actions.
- Clear step-by-step booking form.
- Summary card before final confirmation.

### What would I improve?

- Make the booking flow shorter and calmer.
- Avoid too many promotional elements inside task-heavy screens.
- Use clearer empty states and confirmation states.

### How did this research influence my project?

I updated my app so the service details CTA opens a real booking flow. The booking screen now includes selected service summary, date picker, time picker, address/location, additional notes, booking summary, total price, and confirm booking action.

## 5-10 Minute Presentation Script

1. Introduce Urban Company and why it is relevant.
2. Show the main screenshots: home, listing, details, booking.
3. Explain the user journey from service discovery to confirmation.
4. Point out key UI components and trust signals.
5. Discuss strengths and weaknesses.
6. Explain the ideas adopted in my own Flutter implementation.
7. End with what I improved in my app for Task 3.

## Sources

- Urban Company App Store listing: https://apps.apple.com/us/app/urban-company-home-services/id1032480595
- Urban Company Google Play listing: https://play.google.com/store/apps/details?id=com.urbanclap.urbanclap
- Urban Company website: https://www.urbancompany.com/app/home
