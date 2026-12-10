/// Returns an error message for invalid input, or null when valid.
String? validateName(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (text.length > 50) return 'Max 50 characters';
  return null;
}

String? validateStudentId(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (!RegExp(r'^\d+$').hasMatch(text)) return 'Digits only';
  if (text.length < 7 || text.length > 10) {
    return 'Must be 7–10 digits';
  }
  return null;
}

String? validateEmail(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text)) {
    return 'Invalid email';
  }
  return null;
}

String? validateYear(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  final year = int.tryParse(text);
  if (year == null) return 'Numbers only';
  if (year < 1 || year > 8) return 'Must be 1–8';
  return null;
}
