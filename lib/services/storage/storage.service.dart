import 'dart:io';

import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/storage/dto/upload.dart';

class StorageService {
  static Future<UploadResponse?> uploadFile(File file) async {
    final response = await http.post(
      "/upload",
      headers: {
        'Content-Type': 'multipart/form-data',
      },
      files: [
        {'array_key': 'file', 'file': file}
      ],
    );
    return response != null ? UploadResponse.fromJson(response) : null;
  }
}
