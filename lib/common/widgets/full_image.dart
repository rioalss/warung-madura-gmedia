import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

class FullImageScreen extends StatelessWidget {
  final String imagePath;

  const FullImageScreen({
    super.key,
    required this.imagePath,
  });

  ImageProvider _buildImageProvider(String pathStr) {
    if (pathStr.startsWith('http')) {
      return CachedNetworkImageProvider(pathStr);
    } else {
      return FileImage(File(pathStr));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () => Get.back(),
          child: Hero(
            tag: imagePath,
            child: PhotoView(
              imageProvider: _buildImageProvider(imagePath),
              backgroundDecoration: const BoxDecoration(color: Colors.white),
              minScale: PhotoViewComputedScale.contained,
              maxScale: PhotoViewComputedScale.covered * 2,
            ),
          ),
        ),
      ),
    );
  }
}
