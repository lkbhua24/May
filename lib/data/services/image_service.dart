import 'package:flutter/foundation.dart';
import 'package:universal_io/io.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class ImageService {
  final ImagePicker _picker = ImagePicker();

  Future<List<String>> pickAndCompressImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isEmpty) return [];

    List<String> compressedPaths = [];

    if (kIsWeb) {
      // Web specific handling: just return the blob URLs
      // Compression and file system operations are not supported/needed on web for MVP
      for (var image in images) {
        compressedPaths.add(image.path);
      }
      return compressedPaths;
    }

    // Mobile/Desktop handling
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String imagesDir = path.join(appDir.path, 'images');
    
    // Ensure images directory exists
    await Directory(imagesDir).create(recursive: true);

    for (var image in images) {
      final String fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(image.path)}';
      final String targetPath = path.join(imagesDir, fileName);

      try {
        final XFile? compressedFile = await FlutterImageCompress.compressAndGetFile(
          image.path,
          targetPath,
          quality: 70, // 70% quality
          minWidth: 1080, // Resize to 1080p width
        );

        if (compressedFile != null) {
          compressedPaths.add(compressedFile.path);
        } else {
          // Fallback if compression returns null (e.g. format not supported)
          final File original = File(image.path);
          await original.copy(targetPath);
          compressedPaths.add(targetPath);
        }
      } catch (e) {
        // Fallback: copy original if compression fails
        final File original = File(image.path);
        try {
          await original.copy(targetPath);
          compressedPaths.add(targetPath);
        } catch (_) {}
      }
    }

    return compressedPaths;
  }
}
