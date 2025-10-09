import 'package:flutter/material.dart';
import 'package:warung_madura_gmedia/theme/color.dart';

class BackgroundGradientWidget extends StatelessWidget {
  const BackgroundGradientWidget({super.key, required this.stops});
  final List<double> stops;

  @override
  Widget build(BuildContext context) {
    return  DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [
            Colors.white,
            BaseColor.blue200,
          ],
          stops: stops,
        ),
      ),
    );
  }
}
