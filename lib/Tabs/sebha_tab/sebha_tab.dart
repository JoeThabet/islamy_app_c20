import 'package:flutter/material.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  double turns = 0;
  int counter = 0;
  int currentIndex = 0;

  final List<String> tasbeehList = ['سبحان الله', 'الحمد لله', 'الله أكبر'];

  void onBeadTap() {
    setState(() {
      counter++;
      turns += 1 / 30; // 30 taps = one full circle

      if (counter == 30) {
        counter = 0;
        currentIndex = (currentIndex + 1) % tasbeehList.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background
          Image(
            image: AssetImage(Assets.lib.assets.images.sebhaBackground.path),
            fit: BoxFit.cover,
          ),

          // Content from top to bottom
          SafeArea(
            child: Column(
              children: [
                Image.asset(
                  Assets.lib.assets.images.imgHeader.path,
                  height: 100,
                ),
                const SizedBox(height: 20),
                Text(
                  'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                  style: TextStyle(color: Appcolors.whiteColor, fontSize: 28),
                ),

                // Beads take the remaining space
                Expanded(
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        GestureDetector(
                          onTap: onBeadTap,
                          child: AnimatedRotation(
                            turns: turns,
                            duration: const Duration(milliseconds: 300),
                            child: Image(
                              image: AssetImage(
                                Assets.lib.assets.images.sebha1.path,
                              ),
                              width: 300,
                            ),
                          ),
                        ),
                        IgnorePointer(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                tasbeehList[currentIndex],
                                style: TextStyle(
                                  color: Appcolors.whiteColor,
                                  fontSize: 36,
                                ),
                              ),
                              const SizedBox(height: 30),
                              Text(
                                '$counter',
                                style: TextStyle(
                                  color: Appcolors.whiteColor,
                                  fontSize: 36,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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