import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islamy_app/Tabs/quran_tab/sura_details_screen.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';
import 'package:islamy_app/models/sura_model.dart';

class SurasListView extends StatelessWidget {
  const SurasListView({
    super.key,
    required this.searchText,
    required this.addMostReacent,
  });
  final String searchText;
  final void Function(int) addMostReacent;
  @override
  Widget build(BuildContext context) {
    final suras = SuraModel.allSuras
        .where(
          (element) =>
              element.suraNameAR.contains(searchText) ||
              element.suraNameEN.contains(searchText),
        )
        .toList();

    return suras.isEmpty
        ? Center(
            child: Text(
              'No Match',
              style: TextStyle(color: Appcolors.whiteColor),
            ),
          )
        : Expanded(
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
                    separatorBuilder: (context, index) => Divider(
                      color: Appcolors.whiteColor,
                      endIndent: 44,
                      indent: 44,
                    ),
                    itemCount: suras.length,
                    itemBuilder: (context, index) =>
                        darwSuraTile(context, suras[index], index),
                  ),
                ),
              ],
            ),
          );
  }

  Widget darwSuraTile(BuildContext context, SuraModel suraModel, int index) {
    return ListTile(
      onTap: () {
        addMostReacent(index);
        Navigator.of(
          context,
        ).pushNamed(SuraDetailsScreen.routeName, arguments: suraModel);
      },
      minVerticalPadding: 0,
      contentPadding: EdgeInsets.all(8),
      iconColor: Appcolors.whiteColor,
      textColor: Appcolors.whiteColor,
      leading: Stack(
        alignment: Alignment.center,
        children: [
          SvgPicture.asset(Assets.lib.assets.images.islamyStar),
          Text(
            (suraModel.id),
            style: TextStyle(
              color: Appcolors.whiteColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      title: Text(
        suraModel.suraNameEN,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        "${suraModel.ayasCount}  Verse",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      trailing: Text(
        suraModel.suraNameAR,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}
