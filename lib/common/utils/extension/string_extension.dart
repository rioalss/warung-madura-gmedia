extension StringExtension on String {
  // Return number only from String
  int? get takeNumber {
    return int.tryParse(replaceAll(RegExp('[^0-9]'), ''));
  }
}
