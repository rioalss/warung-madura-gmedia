class PickFileException implements Exception {
  final String message;
  PickFileException(this.message);

  @override
  String toString() => "PickFileException: $message";
}
