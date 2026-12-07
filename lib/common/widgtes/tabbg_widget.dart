import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';

class TabbgWidget extends StatelessWidget {
  const TabbgWidget({super.key, this.imagePtah});
  final String? imagePtah;
 @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (imagePtah != null) Image.asset(imagePtah!, fit: BoxFit.fill),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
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
