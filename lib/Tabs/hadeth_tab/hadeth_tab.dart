import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/common/widgtes/tabbg_widget.dart';
import 'package:islamy_app/gen/assets.gen.dart';

class HadethTab extends StatelessWidget {
  const HadethTab({super.key});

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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image(image: AssetImage(Assets.lib.assets.images.imgHeader.path)),
              SizedBox(height: 55),
              Expanded(
                child: LayoutBuilder(
                  builder: (context,BoxConstraints constraints) {
                    return CarouselSlider.builder(
                      itemCount: 20,
                      options: CarouselOptions(
                        height: constraints.maxHeight,
                        autoPlay: true,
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
                              Image.asset(Assets.lib.assets.images.hadethitembg.path),
                            Column(children: [Text('الحد يث الأول')],)
                            ],

                          ),
                        ),
                      ),
                    );
                  }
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
}
