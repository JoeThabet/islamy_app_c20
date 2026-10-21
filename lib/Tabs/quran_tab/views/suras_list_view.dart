import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';

class SurasListView extends StatelessWidget {
  const SurasListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 15),
          Text(
            'Sura Lists',
            style: TextStyle(
              color: Appcolors.whiteColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) =>
                  Divider(color: Appcolors.whiteColor, endIndent: 44, indent: 44),
              itemCount: 10,
              itemBuilder: (context, index) => ListTile(
                minVerticalPadding: 0,
                contentPadding: EdgeInsets.all(8),
                iconColor: Appcolors.whiteColor,
                textColor: Appcolors.whiteColor,
                tileColor: Appcolors.whiteColor,
                leading: Stack(
                  alignment: AlignmentGeometry.center,
                  children: [
                    SvgPicture.asset(Assets.lib.assets.images.islamyStar),
                    Text(
                      (index + 1).toString(),
                      style: TextStyle(
                        color: Appcolors.whiteColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                title: Text(
                  'data',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  'data',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                trailing: Text(
                  'data',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
