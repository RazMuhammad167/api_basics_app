import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

class ImageService {
  // Mock API endpoint - replace with your actual server URL
  final String uploadUrl = "https://api.escuelajs.co/api/v1/files/upload";

  Future<File?> compressImage(File file) async {
    final tempDir = await getTemporaryDirectory();
    final targetPath = "${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg";

    return await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 70, // Compresses to 70% quality
    ).then((value) => value != null ? File(value.path) : null);
  }

  Future<String> uploadImage(File file) async {
    var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));

    // Create multipart file
    var multipartFile = await http.MultipartFile.fromPath(
      'file', // The key your API expects
      file.path,
    );

    request.files.add(multipartFile);

    // Send request
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201 || response.statusCode == 200) {
      // Assuming API returns JSON with "location" or "url"
      return response.body;
    } else {
      throw Exception("Upload failed with status: ${response.statusCode}");
    }
  }
}