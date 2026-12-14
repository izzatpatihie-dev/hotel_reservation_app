# The Serai Kuching – Hotel Reservation App

[![Flutter CI](https://github.com/izzatpatihie-dev/hotel_reservation_app/actions/workflows/flutter_ci.yml/badge.svg)](https://github.com/izzatpatihie-dev/hotel_reservation_app/actions/workflows/flutter_ci.yml)

Lab Exercise 6.1 – Hotel Booking Application using Flutter (UI design only).

**Student:** Muhammad Izzat bin Patihie (105244)

## Pages

| Page | File | Highlights |
|------|------|------------|
| Signup | `lib/signup_page.dart` | Full name, email, password + confirm, terms checkbox, link to Login |
| Login | `lib/login_page.dart` | Email/username, password, remember me, link to Signup |
| Dashboard | `lib/dashboard_page.dart` | Greeting, hotel banner, quick navigation, booking form with **Date Picker** (check-in/out) and guests **Slider**, bottom navigation |
| Room List | `lib/room_list_page.dart` | Price **Slider**, room type **Radio buttons**, facility **Checkboxes**, room details in **Expansion Panels** |

## Validation & tests

The booking form on the Dashboard uses a `Form` with validators (`lib/booking_validators.dart`):

- Guest name is required (min. 3 characters)
- Email is required and must be valid
- Check-in date is required
- Check-out date is required and must be after check-in

`test/booking_form_test.dart` has a valid and an invalid test for every validator.
`test/pages_test.dart` has smoke tests for the other pages.

```bash
flutter test --coverage
```

## CI

GitHub Actions (`.github/workflows/flutter_ci.yml`) runs `flutter test --coverage` on every push
and uploads the **coverage-report** artifact (`lcov.info` + HTML report).

## Run the app

```bash
flutter pub get
flutter run
```
