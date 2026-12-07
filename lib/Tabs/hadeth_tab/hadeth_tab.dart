import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/common/widgtes/tabbg_widget.dart';
import 'package:islamy_app/gen/assets.gen.dart';
import 'package:islamy_app/models/hadeth_model.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  final List<HadethModel> ahadeth = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadHadethContent();
  }

  Future<void> loadHadethContent() async {
    for (int i = 1; i <= 50; i++) {
      String hadeth = await rootBundle.loadString('lib/assets/Hadeeth/h$i.txt');
      List<String> lines = hadeth.trim().split('\n');
      ahadeth.add(HadethModel(hadethName: lines[0], content: lines.sublist(1)));
    }
    if (!mounted) return;
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        TabbgWidget(
          imagePtah: Assets.lib.assets.images.tajMahalAgraIndia11.path,
        ),
        SafeArea(
          child: Column(
            children: [
              Image.asset(Assets.lib.assets.images.imgHeader.path),
              const SizedBox(height: 55),
              if (isLoading)
                const CircularProgressIndicator()
              else
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return CarouselSlider.builder(
                        itemCount: ahadeth.length,
                        options: CarouselOptions(
                          height: constraints.maxHeight,
                          aspectRatio: 2.0,
                          enlargeCenterPage: true,
                        ),
                        itemBuilder: (context, index, realIndex) =>
                            buildCard(ahadeth[index]),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

Widget buildCard(HadethModel hadeth) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    color: Appcolors.goldColor,
    clipBehavior: Clip.antiAlias,
    child: Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          Assets.lib.assets.images.hadethitembg.path,
          fit: BoxFit.fill,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Column(
            children: [
              Text(
                hadeth.hadethName,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Appcolors.blackColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    hadeth.content.join('\n'),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Appcolors.blackColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.8,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
}
