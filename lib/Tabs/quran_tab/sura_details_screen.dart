import 'package:flutter/material.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';
import 'package:islamy_app/models/sura_model.dart';
import 'package:flutter/services.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});
  static const String routeName = '/SuraDetails';

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> ayat = [];
  @override
  Widget build(BuildContext context) {
    SuraModel suramodel =
        ModalRoute.of(context)!.settings.arguments as SuraModel;
    if (ayat.isEmpty) loadSuraContent(suramodel.id);
    return Scaffold(
      appBar: AppBar(title: Text(suramodel.suraNameEN)),
      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.lib.assets.images.sura.path),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 50,
          children: [
            Center(
              child: Text(
                suramodel.suraNameAR,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Appcolors.goldColor,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  RichText(
                    text: TextSpan(
                      children: ayat.map((e) => TextSpan(text: e + '*'),).toList(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Appcolors.goldColor,
                      ),
                    ),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loadSuraContent(String id) async {
    String date = await rootBundle.loadString('lib/assets/Suras/$id.txt');
    ayat = date.trim().split('\n');
    setState(() {});
  }
}
