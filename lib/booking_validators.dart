/// Validation rules for the booking form on the Dashboard page.
/// Kept in one place so the form and the tests use the same rules.
class BookingValidators {
  static final RegExp _emailPattern = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  static String? guestName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Guest name is required';
    }
    if (value.trim().length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!_emailPattern.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? checkIn(DateTime? checkIn) {
    if (checkIn == null) return 'Please select a check-in date';
    return null;
  }

  static String? checkOut(DateTime? checkIn, DateTime? checkOut) {
    if (checkOut == null) return 'Please select a check-out date';
    if (checkIn != null && !checkOut.isAfter(checkIn)) {
      return 'Check-out must be after check-in';
    }
    return null;
  }
}
