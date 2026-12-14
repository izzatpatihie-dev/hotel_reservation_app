import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/login_page.dart';
import 'package:hotel_reservation_app/room_list_page.dart';
import 'package:hotel_reservation_app/signup_page.dart';

/// Simple smoke tests so the other pages are covered in the coverage report.
void main() {
  testWidgets('Signup page shows all fields', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignupPage()));
    expect(find.text('Create Your Account'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });

  testWidgets('Login page shows all fields', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Email or Username'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
  });

  testWidgets('Room list: radio button filters by room type', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RoomListPage()));
    expect(find.text('Available Rooms (6 of 6)'), findsOneWidget);
    expect(find.byType(Slider), findsOneWidget);

    await tester.ensureVisible(find.text('Suite'));
    await tester.pump();
    await tester.tap(find.text('Suite'));
    await tester.pump();
    expect(find.text('Available Rooms (2 of 6)'), findsOneWidget);
  });

  testWidgets('Room list: checkbox adds facility price', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RoomListPage()));
    expect(find.text('Add-ons: + RM 0 per night'), findsOneWidget);

    await tester.ensureVisible(find.text('Breakfast'));
    await tester.pump();
    await tester.tap(find.text('Breakfast'));
    await tester.pump();
    expect(find.text('Add-ons: + RM 45 per night'), findsOneWidget);
  });
}
