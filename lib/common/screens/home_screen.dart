import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamy_app/Tabs/hadeth_tab/hadeth_tab.dart';
import 'package:islamy_app/Tabs/quran_tab/quran_tab.dart';
import 'package:islamy_app/Tabs/radio_tab/radio_tab.dart';
import 'package:islamy_app/Tabs/sebha_tab/sebha_tab.dart';
import 'package:islamy_app/Tabs/time_tab/time_tab.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = '/HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[index],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          index = value;
          setState(() {});
        },
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Appcolors.goldColor,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        unselectedItemColor: Appcolors.blackColor,
        selectedItemColor: Appcolors.whiteColor,
        items: [
          _buildBottomNavIcon(
            icon: Assets.lib.assets.images.quranIcon,
            label: 'Quran',
          ),
          _buildBottomNavIcon(
            icon: (Assets.lib.assets.images.icHadeth),
            label: 'Hadeth',
          ),
          _buildBottomNavIcon(
            icon: (Assets.lib.assets.images.icSebha),
            label: 'Sebha',
          ),
          _buildBottomNavIcon(
            icon: (Assets.lib.assets.images.icRadio),
            label: 'Radio',
          ),
          _buildBottomNavIcon(
            icon: (Assets.lib.assets.images.icTime),
            label: 'Time',
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavIcon({
    required String icon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        icon,
        width: 26,
        height: 26,
        colorFilter: ColorFilter.mode(Appcolors.blackColor, BlendMode.srcIn),
      ),
      activeIcon: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        decoration: BoxDecoration(
          color: Appcolors.blackColor.withValues(alpha: .6),
          borderRadius: BorderRadius.circular(66),
        ),
        child: SvgPicture.asset(
          icon,
          width: 20,
          height: 20,
          colorFilter: ColorFilter.mode(Appcolors.whiteColor, BlendMode.srcIn),
        ),
      ),
      label: label,
    );
  }
}
