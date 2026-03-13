import 'package:flutter/material.dart';

class PinchZoomImage extends StatelessWidget {

  final String imageUrl;

  const PinchZoomImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {

    return InteractiveViewer(
      minScale: 1,
      maxScale: 4,

      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    );
  }
}