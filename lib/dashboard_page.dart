import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'booking_validators.dart';

const String kGuestName = 'Izzat'; // change to your own name

/// Page 3: Dashboard with hotel info, quick navigation and a booking form
/// (Date Picker for check-in / check-out + Slider for number of guests).
class DashboardPage extends StatefulWidget {
  /// Optional starting dates. Normal app use leaves these empty;
  /// the widget tests use them to check the date validators.
  final DateTime? initialCheckIn;
  final DateTime? initialCheckOut;

  const DashboardPage({super.key, this.initialCheckIn, this.initialCheckOut});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  DateTime? _checkIn;
  DateTime? _checkOut;
  double _guests = 2;

  @override
  void initState() {
    super.initState();
    _checkIn = widget.initialCheckIn;
    _checkOut = widget.initialCheckOut;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  int get _nights {
    if (_checkIn == null || _checkOut == null) return 0;
    return _checkOut!.difference(_checkIn!).inDays;
  }

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  // ---------- Date Picker ----------
  Future<void> _pickCheckIn(FormFieldState<DateTime> field) async {
    final today = _today;
    final picked = await showDatePicker(
      context: context,
      helpText: 'Select check-in date',
      initialDate:
          (_checkIn != null && !_checkIn!.isBefore(today)) ? _checkIn! : today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _checkIn = picked;
      // Clear check-out if it is no longer after the new check-in.
      if (_checkOut != null && !_checkOut!.isAfter(picked)) _checkOut = null;
    });
    field.didChange(picked);
    if (field.hasError) field.validate();
  }

  Future<void> _pickCheckOut(FormFieldState<DateTime> field) async {
    final first = (_checkIn ?? _today).add(const Duration(days: 1));
    final picked = await showDatePicker(
      context: context,
      helpText: 'Select check-out date',
      initialDate:
          (_checkOut != null && !_checkOut!.isBefore(first)) ? _checkOut! : first,
      firstDate: first,
      lastDate: first.add(const Duration(days: 365)),
    );
    if (!mounted || picked == null) return;
    setState(() => _checkOut = picked);
    field.didChange(picked);
    if (field.hasError) field.validate();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primary,
          content: Text(
            'Stay saved for ${_nameController.text.trim()} · '
            '$_nights night(s), ${_guests.round()} guest(s)',
          ),
          action: SnackBarAction(
            label: 'CHOOSE ROOM',
            textColor: AppColors.gold,
            onPressed: () => Navigator.pushNamed(context, '/rooms'),
          ),
        ),
      );
    }
  }

  void _comingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature is coming soon')),
    );
  }

  void _showProfile() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person_rounded, color: AppColors.gold, size: 34),
            ),
            const SizedBox(height: 12),
            const Text(
              kGuestName,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Text('Gold Member', style: TextStyle(color: AppColors.textMuted)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Log Out'),
              onPressed: () => Navigator.of(sheetContext)
                  .pushNamedAndRemoveUntil('/login', (route) => false),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // SingleChildScrollView (not ListView) so every widget is built,
        // which lets the tests find the "Book Now" button.
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGreeting(),
              const SizedBox(height: 20),
              _buildBanner(),
              const SizedBox(height: 16),
              _buildInfoChips(),
              const SizedBox(height: 24),
              _sectionTitle('Explore'),
              const SizedBox(height: 12),
              _buildQuickActions(),
              const SizedBox(height: 24),
              _sectionTitle('About the Hotel'),
              const SizedBox(height: 8),
              const Text(
                'A riverside boutique hotel on the Kuching Waterfront, steps '
                'from the Darul Hana Bridge. Enjoy Sarawakian-inspired '
                'interiors, an infinity pool and authentic local dining.',
                style: TextStyle(color: AppColors.textMuted, height: 1.5),
              ),
              const SizedBox(height: 24),
              _buildBookingCard(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.gold.withValues(alpha: 0.25),
        onDestinationSelected: (index) {
          if (index == 1) Navigator.pushNamed(context, '/rooms');
          if (index == 2) _comingSoon('My Bookings');
          if (index == 3) _showProfile();
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.king_bed_outlined), label: 'Rooms'),
          NavigationDestination(
              icon: Icon(Icons.event_note_outlined), label: 'Bookings'),
          NavigationDestination(
              icon: Icon(Icons.person_outline_rounded), label: 'Profile'),
        ],
      ),
    );
  }

  // ---------- Sections ----------
  Widget _buildGreeting() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundColor: AppColors.primary,
          child: Icon(Icons.person_rounded, color: AppColors.gold),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$_greeting,',
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
              const Text(
                'Welcome, $kGuestName!',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Notifications',
          onPressed: () => _comingSoon('Notifications'),
          icon: const Badge(
            smallSize: 8,
            backgroundColor: AppColors.gold,
            child: Icon(Icons.notifications_none_rounded),
          ),
        ),
      ],
    );
  }

  Widget _buildBanner() {
    return SizedBox(
      height: 210,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const HotelImage(url: kBannerImage, radius: 22),
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.7),
                ],
              ),
            ),
          ),
          Positioned(
            top: 14,
            right: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star_rounded, color: AppColors.gold, size: 18),
                  SizedBox(width: 4),
                  Text('4.8', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const Positioned(
            left: 18,
            right: 18,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kHotelName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on_rounded, color: AppColors.gold, size: 16),
                    SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Kuching Waterfront, Sarawak',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChips() {
    Widget chip(IconData icon, String text) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE3E8E6)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: AppColors.primaryLight),
              const SizedBox(width: 6),
              Text(text, style: const TextStyle(fontSize: 12.5)),
            ],
          ),
        );

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        chip(Icons.wifi_rounded, 'Free Wi-Fi'),
        chip(Icons.pool_rounded, 'Infinity Pool'),
        chip(Icons.restaurant_rounded, 'Local Dining'),
        chip(Icons.access_time_rounded, 'Check-in 2 PM'),
      ],
    );
  }

  Widget _buildQuickActions() {
    Widget action(IconData icon, String label, VoidCallback onTap) => Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                children: [
                  Container(
                    height: 58,
                    width: 58,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(icon, color: AppColors.primary, size: 28),
                  ),
                  const SizedBox(height: 8),
                  Text(label,
                      style: const TextStyle(
                          fontSize: 12.5, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        );

    return Row(
      children: [
        action(Icons.king_bed_rounded, 'Rooms',
            () => Navigator.pushNamed(context, '/rooms')),
        action(Icons.room_service_rounded, 'Dining', () => _comingSoon('Dining')),
        action(Icons.spa_rounded, 'Spa', () => _comingSoon('Spa')),
        action(Icons.local_offer_rounded, 'Offers', () => _comingSoon('Offers')),
      ],
    );
  }

  Widget _buildBookingCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Icon(Icons.event_available_rounded, color: AppColors.gold),
                SizedBox(width: 8),
                Text(
                  'Plan Your Stay',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('guestName'),
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: appInputDecoration(
                label: 'Guest Name',
                icon: Icons.badge_outlined,
              ),
              validator: BookingValidators.guestName,
            ),
            const SizedBox(height: 14),
            TextFormField(
              key: const Key('guestEmail'),
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: appInputDecoration(
                label: 'Email Address',
                icon: Icons.mail_outline_rounded,
              ),
              validator: BookingValidators.email,
            ),
            const SizedBox(height: 14),
            _dateField(
              key: const Key('checkInField'),
              label: 'Check-in Date',
              icon: Icons.login_rounded,
              value: _checkIn,
              validator: () => BookingValidators.checkIn(_checkIn),
              onTap: _pickCheckIn,
            ),
            const SizedBox(height: 12),
            _dateField(
              key: const Key('checkOutField'),
              label: 'Check-out Date',
              icon: Icons.logout_rounded,
              value: _checkOut,
              validator: () => BookingValidators.checkOut(_checkIn, _checkOut),
              onTap: _pickCheckOut,
            ),
            if (_nights > 0) ...[
              const SizedBox(height: 10),
              Text(
                '$_nights night${_nights == 1 ? '' : 's'} stay',
                style: const TextStyle(
                  color: AppColors.primaryLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 18),
            Row(
              children: [
                const Icon(Icons.groups_rounded, color: AppColors.primaryLight),
                const SizedBox(width: 8),
                const Text('Guests', style: TextStyle(fontWeight: FontWeight.w600)),
                const Spacer(),
                Text(
                  '${_guests.round()} ${_guests.round() == 1 ? 'adult' : 'adults'}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Slider(
              value: _guests,
              min: 1,
              max: 6,
              divisions: 5,
              label: '${_guests.round()}',
              activeColor: AppColors.primary,
              inactiveColor: AppColors.primary.withValues(alpha: 0.15),
              onChanged: (v) => setState(() => _guests = v),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              icon: const Icon(Icons.check_circle_outline_rounded),
              label: const Text('Book Now'),
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }

  /// A tappable date box that opens the Date Picker and can show an error.
  Widget _dateField({
    required Key key,
    required String label,
    required IconData icon,
    required DateTime? value,
    required String? Function() validator,
    required Future<void> Function(FormFieldState<DateTime>) onTap,
  }) {
    return FormField<DateTime>(
      key: key,
      validator: (_) => validator(),
      builder: (field) {
        final hasError = field.hasError;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => onTap(field),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F6F5),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: hasError ? AppColors.error : const Color(0xFFDCE4E2),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(icon, color: AppColors.primaryLight, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label,
                              style: const TextStyle(
                                  color: AppColors.textMuted, fontSize: 12)),
                          const SizedBox(height: 2),
                          Text(
                            value == null ? 'Select date' : formatDate(value),
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.calendar_month_rounded,
                        color: AppColors.gold, size: 20),
                  ],
                ),
              ),
            ),
            if (hasError)
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 6),
                child: Text(
                  field.errorText!,
                  style: const TextStyle(color: AppColors.error, fontSize: 12),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _sectionTitle(String text) => Text(
        text,
        style: const TextStyle(
          color: AppColors.textDark,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      );
}
