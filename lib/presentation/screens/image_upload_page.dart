import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widget/image_upload_provider.dart';

class ImageUploadPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Image Portal"), elevation: 0),
      body: Consumer<ImageUploadProvider>(
        builder: (context, provider, _) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildImagePreview(provider),
                const SizedBox(height: 30),
                if (provider.isUploading)
                  const LinearProgressIndicator()
                else
                  ElevatedButton.icon(
                    onPressed: provider.pickAndUploadImage,
                    icon: const Icon(Icons.cloud_upload_outlined),
                    label: const Text("Select & Upload Image"),
                    style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
                  ),
                if (provider.error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(provider.error!, style: const TextStyle(color: Colors.red)),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildImagePreview(ImageUploadProvider provider) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      clipBehavior: Clip.antiAlias,
      child: provider.selectedImage == null
          ? const Center(child: Text("No image selected"))
          : provider.uploadedImageUrl != null
          ? Image.network(provider.uploadedImageUrl!, fit: BoxFit.cover)
          : Image.file(provider.selectedImage!, fit: BoxFit.cover),
    );
  }
}