import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamy_app/Tabs/quran_tab/views/most_recent_view.dart';
import 'package:islamy_app/Tabs/quran_tab/views/suras_list_view.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/common/widgtes/tabbg_widget.dart';
import 'package:islamy_app/data/cashing_keys.dart';
import 'package:islamy_app/gen/assets.gen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> mostReacent = [];
  String searchText = '';
  late SharedPreferences pref;
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(Assets.lib.assets.images.quranBG.path),
        const TabbgWidget(),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(Assets.lib.assets.images.imgHeader.path),
                ),
                SizedBox(height: 20),
                TextField(
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                  style: TextStyle(color: Appcolors.whiteColor),
                  decoration: InputDecoration(
                    hintText: 'Sura Name',
                    hintStyle: TextStyle(
                      color: Appcolors.whiteColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    filled: true,
                    fillColor: Appcolors.blackColor.withAlpha(7),
                    prefixIcon: SvgPicture.asset(
                      Assets.lib.assets.images.quranIcon,
                      fit: BoxFit.scaleDown,
                      colorFilter: ColorFilter.mode(
                        Appcolors.goldColor,
                        BlendMode.srcIn,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Appcolors.goldColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Appcolors.goldColor),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Appcolors.goldColor),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                if (mostReacent.isNotEmpty) ...{
                  MostRecentView(mostReacent: mostReacent),
                },
                SurasListView(searchText: searchText, addMostReacent: (p0) {}),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void addMostReacent(int index) {
    if (mostReacent.contains(index)) {
      mostReacent.remove(index);
      mostReacent.insert(0, index);
    } else {
      mostReacent.insert(0, index);
    }
    List<String> strIndex = mostReacent.map((e) => e.toString()).toList();
    pref.setStringList(CashingKeys.mostReacent,strIndex);
    setState(() {});
  }

  void readMostReacent() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    mostReacent =
        (pref.getStringList(
          CashingKeys.mostReacent,
        ))?.map((strIndex) => int.parse(strIndex)).toList() ??
        [];
  }
}
