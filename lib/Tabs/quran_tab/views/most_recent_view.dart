import 'package:flutter/material.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';
import 'package:islamy_app/models/sura_model.dart';

// ignore: must_be_immutable
class MostRecentView extends StatelessWidget {
  List<int> mostReacent = [];
  MostRecentView({super.key, required this.mostReacent});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Most recently', style: TextStyle(color: Appcolors.whiteColor)),
        SizedBox(height: 10),
        SizedBox(
          height: 150,
          child: ListView.builder(
            itemCount: mostReacent.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              int suraIndex = mostReacent[index];
              SuraModel sura = SuraModel.allSuras[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 5),
                color: Appcolors.goldColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25.0,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          Text(
                            sura.suraNameEN,
                            style: TextStyle(
                              color: Appcolors.blackColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                          Text(
                            sura.suraNameAR,
                            style: TextStyle(
                              color: Appcolors.blackColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                          Text(
                            sura.ayasCount,
                            style: TextStyle(
                              color: Appcolors.blackColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      Image.asset(
                        Assets.lib.assets.images.suraImage.path,
                        width: 150,
                        height: 136,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
