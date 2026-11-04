import 'package:flutter/material.dart';
import 'package:islamy_app/common/screens/home_screen.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  int currentPage = 0;
  final PageController controller = PageController();
  final List<Map<String, String>> pages = [
    {
      'image': Assets.lib.assets.images.frame3.path,
      'title': 'Welcome To Islmi App',
      'text': '',
    },
    {
      'image':  Assets.lib.assets.images.frame31.path ,
      'title': 'Welcome To Islami',
      'text': 'We Are Very Excited To Have You In Our Community',
    },
    {
      'image': Assets.lib.assets.images.frame32.path,
      'title': 'Reading the Quran',
      'text': 'Read, and your Lord is the Most Generous',
    },
    {
      'image': Assets.lib.assets.images.frame33.path,
      'title': 'Bearish',
      'text': 'Praise the name of your Lord, the Most High',
    },
    {
      'image': Assets.lib.assets.images.frame34.path  ,
      'title': 'Holy Quran Radio',
      'text':
          'You can listen to the Holy Quran Radio through the application for free and easily',
    },
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void next() {
    if (currentPage == pages.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void back() {
    controller.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.blackColor,
      body: SafeArea(
        child: Column(
          children: [
            Image.asset(Assets.lib.assets.images.imgHeader.path, height: 96),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        Expanded(child: Image.asset(page['image']!)),
                        Text(
                          page['title']!,
                          style: const TextStyle(color: Appcolors.goldColor, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page['text']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Appcolors.goldColor, fontSize: 14),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back (hidden on first page but keeps its space)
                  Opacity(
                    opacity: currentPage == 0 ? 0 : 1,
                    child: TextButton(
                      onPressed: currentPage == 0 ? null : back,
                      child: const Text('Back', style: TextStyle(color: Appcolors.goldColor)),
                    ),
                  ),
                  // Dots
                  Row(
                    children: List.generate(pages.length, (index) {
                      final active = index == currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        height: 7,
                        width: active ? 20 : 7,
                        decoration: BoxDecoration(
                          color: active ? Appcolors.goldColor : Colors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    }),
                  ),
                  // Next / Finish
                  TextButton(
                    onPressed: next,
                    child: Text(
                      currentPage == pages.length - 1 ? 'Finish' : 'Next',
                      style: const TextStyle(color: Appcolors.goldColor),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
