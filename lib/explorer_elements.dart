import 'dart:io';

Future<void> something() async {
  final root = Directory('/');
  try {
    await for (var entity in root.list(recursive: true, followLinks: false)) {
      if (entity is File) {
        try {
          final size = await entity.length();
          print('${entity.path} -> $size bytes');
        } catch (e) {
          print('Could not get size for ${entity.path}: $e');
        }
      } else if (entity is Directory) {
        print('${entity.path}/');
      }
    }
  } catch (e) {
    print('Error listing files: $e');
  }
}
