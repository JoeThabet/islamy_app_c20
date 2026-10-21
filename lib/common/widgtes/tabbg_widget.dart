import 'package:flutter/material.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';

class TabbgWidget extends StatelessWidget {
  const TabbgWidget({super.key, required this.imagePtah});
  final String imagePtah;
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(imagePtah, fit: BoxFit.fill),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentGeometry.topCenter,
              end: AlignmentGeometry.bottomCenter,
              colors: [
                Appcolors.blackColor.withValues(alpha: 0.7),
                Appcolors.blackColor.withValues(alpha: 1),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
