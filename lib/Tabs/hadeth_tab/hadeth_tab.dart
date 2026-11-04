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

final List<HadethModel> ahadeth = [];
bool isLoading = true;

class _HadethTabState extends State<HadethTab> {
  @override
  Widget build(BuildContext context) {
    if (ahadeth.isEmpty) loadHadethContent();
    return Stack(
      fit: StackFit.expand,
      children: [
        TabbgWidget(
          imagePtah: Assets.lib.assets.images.tajMahalAgraIndia11.path,
        ),
        SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image(image: AssetImage(Assets.lib.assets.images.imgHeader.path)),
              SizedBox(height: 55),
              if (isLoading)
                CircularProgressIndicator()
              else
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, BoxConstraints constraints) {
                      return CarouselSlider.builder(
                        itemCount: ahadeth.length,
                        options: CarouselOptions(
                          height: constraints.maxHeight,
                          // autoPlay: true,
                          aspectRatio: 2.0,
                          enlargeCenterPage: true,
                        ),
                        itemBuilder: (context, index, realIndex) => Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(20),
                          ),
                          color: Appcolors.goldColor,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  Assets.lib.assets.images.hadethitembg.path,
                                ),
                                Column(
                                  children: [
                                    Text(
                                      ahadeth[index].hadethName,
                                      style: TextStyle(
                                        color: Appcolors.blackColor,
                                        fontSize: 20,
                                      ),
                                    ),
                                    Text(
                                      textDirection: TextDirection.rtl,
                                      ahadeth[index].content.join("\n"),
                                      style: TextStyle(
                                        color: Appcolors.blackColor,
                                        fontSize: 25,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              // Expanded(
              //   child: PageView.builder(
              //     controller: PageController(
              //       viewportFraction: 300 / 430,
              //       initialPage: 3,
              //     ),
              //     scrollDirection: Axis.horizontal,
              //     itemCount: 20,
              //     itemBuilder: (context, index) {},
              //   ),
              // ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> loadHadethContent() async {
    for (int i = 1; i <= 50; i++) {
      String hadeth = await rootBundle.loadString('lib/assets/$i.txt');
      hadeth = hadeth.trim();
      List<String> splittedhadeth = hadeth.split('\n') ;
      ahadeth.add(
        HadethModel(
          hadethName: splittedhadeth[0],
          content: splittedhadeth.sublist(1),
        ),
      );
    }
    setState(() {
      isLoading = true;
    });
  }
}
