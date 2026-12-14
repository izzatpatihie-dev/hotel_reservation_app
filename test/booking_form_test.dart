import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_validators.dart';
import 'package:hotel_reservation_app/dashboard_page.dart';

/// Opens the Dashboard (optionally with dates already chosen).
Future<void> pumpDashboard(
  WidgetTester tester, {
  DateTime? checkIn,
  DateTime? checkOut,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: DashboardPage(initialCheckIn: checkIn, initialCheckOut: checkOut),
    ),
  );
}

/// Scrolls to the "Book Now" button and taps it.
Future<void> tapBookNow(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Book Now'));
  await tester.pump();
  await tester.tap(find.text('Book Now'));
  await tester.pump();
}

final checkInDate = DateTime(2030, 1, 10);
final checkOutDate = DateTime(2030, 1, 13);

void main() {
  // ---------------- Guest name ----------------
  group('Guest name validator', () {
    testWidgets('error when guest name is empty', (tester) async {
      await pumpDashboard(tester);
      await tapBookNow(tester);
      expect(find.text('Guest name is required'), findsOneWidget);
    });

    testWidgets('no error when guest name is filled', (tester) async {
      await pumpDashboard(tester);
      await tester.enterText(find.byKey(const Key('guestName')), 'Aminah');
      await tapBookNow(tester);
      expect(find.text('Guest name is required'), findsNothing);
      expect(find.text('Name must be at least 3 characters'), findsNothing);
    });

    testWidgets('error when guest name is too short', (tester) async {
      await pumpDashboard(tester);
      await tester.enterText(find.byKey(const Key('guestName')), 'Al');
      await tapBookNow(tester);
      expect(find.text('Name must be at least 3 characters'), findsOneWidget);
    });
  });

  // ---------------- Email ----------------
  group('Email validator', () {
    testWidgets('error when email is empty', (tester) async {
      await pumpDashboard(tester);
      await tapBookNow(tester);
      expect(find.text('Email is required'), findsOneWidget);
    });

    testWidgets('error when email format is invalid', (tester) async {
      await pumpDashboard(tester);
      await tester.enterText(find.byKey(const Key('guestEmail')), 'aminah@');
      await tapBookNow(tester);
      expect(find.text('Enter a valid email address'), findsOneWidget);
    });

    testWidgets('no error when email is valid', (tester) async {
      await pumpDashboard(tester);
      await tester.enterText(
          find.byKey(const Key('guestEmail')), 'aminah@gmail.com');
      await tapBookNow(tester);
      expect(find.text('Email is required'), findsNothing);
      expect(find.text('Enter a valid email address'), findsNothing);
    });
  });

  // ---------------- Check-in date ----------------
  group('Check-in validator', () {
    testWidgets('error when check-in date is not selected', (tester) async {
      await pumpDashboard(tester);
      await tapBookNow(tester);
      expect(find.text('Please select a check-in date'), findsOneWidget);
    });

    testWidgets('no error when check-in date is selected', (tester) async {
      await pumpDashboard(tester, checkIn: checkInDate);
      await tapBookNow(tester);
      expect(find.text('Please select a check-in date'), findsNothing);
    });
  });

  // ---------------- Check-out date ----------------
  group('Check-out validator', () {
    testWidgets('error when check-out date is not selected', (tester) async {
      await pumpDashboard(tester, checkIn: checkInDate);
      await tapBookNow(tester);
      expect(find.text('Please select a check-out date'), findsOneWidget);
    });

    testWidgets('error when check-out is not after check-in', (tester) async {
      await pumpDashboard(
        tester,
        checkIn: checkInDate,
        checkOut: DateTime(2030, 1, 8), // before check-in
      );
      await tapBookNow(tester);
      expect(find.text('Check-out must be after check-in'), findsOneWidget);
    });

    testWidgets('no error when check-out is after check-in', (tester) async {
      await pumpDashboard(tester, checkIn: checkInDate, checkOut: checkOutDate);
      await tapBookNow(tester);
      expect(find.text('Check-out must be after check-in'), findsNothing);
      expect(find.text('Please select a check-out date'), findsNothing);
    });
  });

  // ---------------- Whole form ----------------
  testWidgets('valid form shows the booking confirmation', (tester) async {
    await pumpDashboard(tester, checkIn: checkInDate, checkOut: checkOutDate);
    await tester.enterText(find.byKey(const Key('guestName')), 'Aminah');
    await tester.enterText(
        find.byKey(const Key('guestEmail')), 'aminah@gmail.com');
    await tapBookNow(tester);
    expect(find.textContaining('Stay saved for Aminah'), findsOneWidget);
  });

  // ---------------- Pure validator unit tests ----------------
  group('BookingValidators (unit)', () {
    test('guestName', () {
      expect(BookingValidators.guestName(''), 'Guest name is required');
      expect(BookingValidators.guestName('Aminah'), isNull);
    });

    test('email', () {
      expect(BookingValidators.email('abc'), 'Enter a valid email address');
      expect(BookingValidators.email('abc@unimas.my'), isNull);
    });

    test('checkIn', () {
      expect(BookingValidators.checkIn(null), isNotNull);
      expect(BookingValidators.checkIn(checkInDate), isNull);
    });

    test('checkOut', () {
      expect(BookingValidators.checkOut(checkInDate, checkInDate),
          'Check-out must be after check-in');
      expect(BookingValidators.checkOut(checkInDate, checkOutDate), isNull);
    });
  });
}
