import 'package:flutter/material.dart';

/// Shared colours, styles and small reusable widgets so every page
/// keeps the same look (deep emerald + gold "Borneo luxury" theme).
class AppColors {
  static const Color primary = Color(0xFF0F3D3E); // deep emerald
  static const Color primaryLight = Color(0xFF1F6F6B);
  static const Color gold = Color(0xFFC9A227); // accent
  static const Color cream = Color(0xFFF7F4EE); // background
  static const Color card = Colors.white;
  static const Color textDark = Color(0xFF1C2B2D);
  static const Color textMuted = Color(0xFF6B7B7C);
  static const Color error = Color(0xFFB3261E);
}

const String kHotelName = 'The Serai Kuching';
const String kHotelTagline = 'Riverside Boutique Hotel · Sarawak';

// Hotel photos (loaded from the internet). If a photo cannot load,
// HotelImage shows a styled placeholder instead, so the UI never breaks.
const String kBannerImage =
    'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=1200';

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.gold,
      surface: AppColors.card,
    ),
    scaffoldBackgroundColor: AppColors.cream,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    ),
  );
}

/// One consistent style for every text field in the app.
InputDecoration appInputDecoration({
  required String label,
  required IconData icon,
  String? hint,
  Widget? suffix,
}) {
  OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: c, width: w),
      );
  return InputDecoration(
    labelText: label,
    hintText: hint,
    prefixIcon: Icon(icon, color: AppColors.primaryLight),
    suffixIcon: suffix,
    filled: true,
    fillColor: const Color(0xFFF3F6F5),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    enabledBorder: border(const Color(0xFFDCE4E2)),
    focusedBorder: border(AppColors.primary, 1.6),
    errorBorder: border(AppColors.error),
    focusedErrorBorder: border(AppColors.error, 1.6),
  );
}

/// Formats a date like "12 Dec 2026" without needing the intl package.
String formatDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${d.day} ${months[d.month - 1]} ${d.year}';
}

/// Network image with rounded corners and a branded fallback.
class HotelImage extends StatelessWidget {
  final String url;
  final double height;
  final double? width;
  final double radius;

  const HotelImage({
    super.key,
    required this.url,
    this.height = 180,
    this.width,
    this.radius = 18,
  });

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      height: height,
      width: width,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.apartment_rounded, color: AppColors.gold, size: 40),
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.network(
        url,
        height: height,
        width: width,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : placeholder,
        errorBuilder: (context, error, stack) => placeholder,
      ),
    );
  }
}

/// Logo + hotel name used on the Signup and Login pages.
class BrandHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const BrandHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.12),
            border: Border.all(color: AppColors.gold, width: 2),
          ),
          child: const Icon(Icons.hotel_rounded, color: AppColors.gold, size: 40),
        ),
        const SizedBox(height: 14),
        const Text(
          kHotelName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          kHotelTagline,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 13),
        ),
        const SizedBox(height: 28),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 13),
        ),
      ],
    );
  }
}

/// Emerald gradient background with a white rounded form card on top.
/// Used by the Signup and Login pages so they look like a matching pair.
class AuthScaffold extends StatelessWidget {
  final Widget header;
  final Widget form;

  const AuthScaffold({super.key, required this.header, required this.form});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primaryLight],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
              child: ConstrainedBox(
                // Keeps the form a nice width on tablets / web.
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  children: [
                    header,
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.18),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: form,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
