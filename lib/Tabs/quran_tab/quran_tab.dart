import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamy_app/Tabs/quran_tab/views/most_recent_view.dart';
import 'package:islamy_app/Tabs/quran_tab/views/suras_list_view.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/common/widgtes/tabbg_widget.dart';
import 'package:islamy_app/gen/assets.gen.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        TabbgWidget(imagePtah: Assets.lib.assets.images.quranIcon),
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
                MostRecentView(),
                SurasListView(),
            ],
            ),
          ),
        ),
      ],
    );
  }
}
