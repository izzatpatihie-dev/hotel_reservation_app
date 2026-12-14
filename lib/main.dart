import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'dashboard_page.dart';
import 'login_page.dart';
import 'room_list_page.dart';
import 'signup_page.dart';

void main() {
  runApp(const HotelReservationApp());
}

class HotelReservationApp extends StatelessWidget {
  const HotelReservationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Serai Kuching',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      // Page 1 (Signup) opens first.
      initialRoute: '/',
      routes: {
        '/': (context) => const SignupPage(),
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/rooms': (context) => const RoomListPage(),
      },
    );
  }
}
