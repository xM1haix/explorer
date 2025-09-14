import "dart:io";

import "package:flutter/material.dart";

///
Future<void> something() async {
  final root = Directory("/");
  try {
    await for (final entity in root.list(recursive: true, followLinks: false)) {
      if (entity is File) {
        try {
          final size = await entity.length();
          debugPrint("${entity.path} -> $size bytes");
        } catch (e) {
          debugPrint("Could not get size for ${entity.path}: $e");
        }
      } else if (entity is Directory) {
        debugPrint("${entity.path}/");
      }
    }
  } catch (e) {
    debugPrint("Error listing files: $e");
  }
}
