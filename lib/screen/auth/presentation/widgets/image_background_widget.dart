import 'package:flutter/material.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';

class ImageBackgroundWidget extends StatelessWidget {
  const ImageBackgroundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final imageList = [
      Assets.images.bg1.path,
      Assets.images.bg2.path,
      Assets.images.bg3.path,
    ];

    return Row(
      children: imageList
          .map((path) => Expanded(
                child: Image.asset(
                  path,
                  fit: BoxFit.fitHeight,
                ),
              ))
          .toList(),
    );
  }
}
