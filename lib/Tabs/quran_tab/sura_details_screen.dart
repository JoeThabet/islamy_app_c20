import 'package:flutter/material.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';

class SuraDetailsScreen extends StatelessWidget {
  const SuraDetailsScreen({super.key});
  static const String routeName = '/SuraDetails';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('data')),
      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.lib.assets.images.sura.path),
          ),
        ),
        child: Column(
          spacing: 50,
          children: [
            Text(
              'data',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Appcolors.goldColor,
              ),
            ),
            Text(
              'data',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Appcolors.goldColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
