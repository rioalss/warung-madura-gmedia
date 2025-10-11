import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:warung_madura_gmedia/common/data/model/file_exception.dart';

/// ------------------------------------------------------------
/// 🔧 Helper Functions
/// ------------------------------------------------------------
double _bytesToMB(int bytes) => bytes / (1024 * 1024);

bool _isFileTooLarge(PlatformFile file, double maxFileSizeMB) {
  return _bytesToMB(file.size) > maxFileSizeMB;
}

Future<bool> _isImageTooLarge(XFile file, double maxFileSizeMB) async {
  final bytes = await file.length();
  return _bytesToMB(bytes) > maxFileSizeMB;
}

/// ------------------------------------------------------------
/// 📄 Pick PDF File
/// ------------------------------------------------------------
Future<FilePickerResult?> pickPDFFile({double maxFileSizeInMB = 5}) async {
  final result = await FilePicker.platform.pickFiles(
    dialogTitle: "Pilih File PDF",
    allowedExtensions: ['pdf'],
    type: FileType.custom,
  );

  if (result == null) return null; // user cancel

  final file = result.files.single;
  if (_isFileTooLarge(file, maxFileSizeInMB)) {
    throw PickFileException(
      "Ukuran file '${file.name}' terlalu besar (${_bytesToMB(file.size).toStringAsFixed(2)} MB). "
      "Maksimal $maxFileSizeInMB MB.",
    );
  }

  return result;
}

/// ------------------------------------------------------------
/// 📊 Pick Excel File
/// ------------------------------------------------------------
Future<FilePickerResult?> pickExcelFile({double maxFileSizeInMB = 5}) async {
  final result = await FilePicker.platform.pickFiles(
    dialogTitle: "Pilih File Excel",
    allowedExtensions: ['xlsx'],
    type: FileType.custom,
  );

  if (result == null) return null;

  final file = result.files.single;
  if (_isFileTooLarge(file, maxFileSizeInMB)) {
    throw PickFileException(
      "File '${file.name}' terlalu besar (${_bytesToMB(file.size).toStringAsFixed(2)} MB). "
      "Maksimal $maxFileSizeInMB MB.",
    );
  }

  return result;
}

/// Global helper for safe DateTime parsing.
DateTime? parseDate(dynamic value) {
  if (value == null) return null;

  if (value is DateTime) return value;

  if (value is int) {
    if (value.toString().length == 10) {
      return DateTime.fromMillisecondsSinceEpoch(value * 1000);
    }
    return DateTime.fromMillisecondsSinceEpoch(value);
  }

  if (value is String && value.isNotEmpty) {
    try {
      return DateTime.tryParse(value);
    } catch (_) {
      return null;
    }
  }

  return null;
}

/// ------------------------------------------------------------
/// 🧾 Pick Generic File (PDF, JPG, PNG, Excel)
/// ------------------------------------------------------------
Future<FilePickerResult?> pickFile({double maxFileSizeInMB = 5}) async {
  final result = await FilePicker.platform.pickFiles(
    dialogTitle: "Pilih File",
    allowedExtensions: ['pdf', 'jpg', 'png', 'xlsx'],
    type: FileType.custom,
  );

  if (result == null) return null;

  final file = result.files.single;
  if (_isFileTooLarge(file, maxFileSizeInMB)) {
    throw PickFileException(
      "File '${file.name}' terlalu besar (${_bytesToMB(file.size).toStringAsFixed(2)} MB). "
      "Maksimal $maxFileSizeInMB MB.",
    );
  }

  return result;
}

/// ------------------------------------------------------------
/// 📂 Pick Multiple Files
/// ------------------------------------------------------------
Future<FilePickerResult?> pickMultipleFile({
  List<String>? allowedExtensions,
  double maxFileSizeInMB = 5,
}) async {
  final result = await FilePicker.platform.pickFiles(
    dialogTitle: "Pilih Beberapa File",
    allowedExtensions: allowedExtensions ?? ['pdf', 'jpg', 'png', 'xlsx'],
    type: FileType.custom,
    allowMultiple: true,
  );

  if (result == null) return null;

  final filteredFiles =
      result.files.where((f) => !_isFileTooLarge(f, maxFileSizeInMB)).toList();

  if (filteredFiles.isEmpty) {
    throw PickFileException(
      "Semua file melebihi batas ukuran maksimal $maxFileSizeInMB MB.",
    );
  }

  return FilePickerResult(filteredFiles);
}

/// ------------------------------------------------------------
/// 🖼️ Pick Single Image
/// ------------------------------------------------------------
Future<XFile?> pickImageFile({
  ImageSource source = ImageSource.gallery,
  double maxFileSizeInMB = 5,
}) async {
  final picker = ImagePicker();

  final XFile? image = await picker.pickImage(
    source: source,
    imageQuality: 100,
    preferredCameraDevice: CameraDevice.rear,
  );

  if (image == null) return null;

  if (await _isImageTooLarge(image, maxFileSizeInMB)) {
    throw PickFileException(
      "Ukuran file '${image.name}' terlalu besar (> $maxFileSizeInMB MB).",
    );
  }

  return image;
}

/// ------------------------------------------------------------
/// 🖼️ Pick Multiple Images
/// ------------------------------------------------------------
Future<List<XFile>?> pickMultipleImageFile({
  double maxFileSizeInMB = 5,
}) async {
  final picker = ImagePicker();
  final List<XFile> images = await picker.pickMultiImage(imageQuality: 80);

  if (images.isEmpty) return null;

  final filtered = <XFile>[];
  for (final img in images) {
    if (!await _isImageTooLarge(img, maxFileSizeInMB)) {
      filtered.add(img);
    }
  }

  if (filtered.isEmpty) {
    throw PickFileException(
      "Semua gambar melebihi batas ukuran maksimal $maxFileSizeInMB MB.",
    );
  }

  return filtered;
}
