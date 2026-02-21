import 'dart:io';
import 'dart:convert'; // ADDED for jsonDecode
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/image_service.dart';

class ImageUploadProvider extends ChangeNotifier {
  final ImageService _imageService = ImageService();
  final ImagePicker _picker = ImagePicker();

  File? _selectedImage;
  String? _uploadedImageUrl;
  bool _isUploading = false;
  String? _error;

  File? get selectedImage => _selectedImage;
  String? get uploadedImageUrl => _uploadedImageUrl;
  bool get isUploading => _isUploading;
  String? get error => _error;

  Future<void> pickAndUploadImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      _selectedImage = File(pickedFile.path);
      _error = null;
      _uploadedImageUrl = null;
      notifyListeners();

      await _processUpload();
    }
  }

  Future<void> _processUpload() async {
    _isUploading = true;
    notifyListeners();

    try {
      // 1. Compress (Uses your ImageService logic)
      File? compressedFile = await _imageService.compressImage(_selectedImage!);

      // 2. Upload
      final responseBody = await _imageService.uploadImage(compressedFile ?? _selectedImage!);

      // FIX: Parse the JSON response to get the 'location' key
      final Map<String, dynamic> responseData = jsonDecode(responseBody);
      _uploadedImageUrl = responseData['location'];

    } catch (e) {
      _error = "Upload failed. Check your internet.";
      debugPrint("Upload Error: $e");
    } finally {
      _isUploading = false;
      notifyListeners();
    }
  }
}