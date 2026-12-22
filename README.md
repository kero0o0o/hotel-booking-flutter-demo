# Hotel Booking App — Flutter demo (Arabic-first)

A hotel booking app for guests, built with Flutter. Arabic (RTL) by default, with an English switch.

**Demo project:** no real payments are made.

![Hotel booking app screens](screenshots/cover.png)

| Home | Rooms | Checkout | Confirmed | English |
|---|---|---|---|---|
| ![](screenshots/1_home.png) | ![](screenshots/2_rooms.png) | ![](screenshots/4_checkout.png) | ![](screenshots/5_confirmed.png) | ![](screenshots/6_english.png) |

## Features

- Pick check-in and check-out dates and the number of guests
- Rooms filtered by capacity, with prices per night
- Room details and what's included
- Checkout with guest details, Saudi mobile number validation, and a choice of mada, Apple Pay or Visa/Mastercard
- Price summary with 15% VAT
- Booking confirmation with a reference number, plus a "My bookings" screen
- Full Arabic support: RTL layout, Arabic-Indic digits, Arabic dates and SAR currency format
- Instant Arabic ⇄ English switch

## Run it

```bash
flutter create .
flutter pub get
flutter run
```

Needs Flutter 3.27 or newer.

---

Built by **Kero**, a Flutter and web developer.
