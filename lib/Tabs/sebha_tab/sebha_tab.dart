import 'package:flutter/material.dart';
import 'package:islamy_app/gen/assets.gen.dart';

class SebhaTab extends StatelessWidget {
  const SebhaTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image(image: AssetImage(Assets.lib.assets.images.imgHeader.path)),
        ],
      ),
    );
  }
}
