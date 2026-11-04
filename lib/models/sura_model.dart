import 'package:islamy_app/data/suras_names.dart';

class SuraModel {
  final String id;
  final String suraNameAR;
  final String suraNameEN;
  final String ayasCount;

  SuraModel({
    required this.suraNameAR,
    required this.suraNameEN,
    required this.ayasCount,
    required this.id,
  });

  static List<SuraModel> get allSuras {
    List<SuraModel> dataList = [];
    for (int i = 0; i < SurasData.arabicAuranSuras.length; i++) {
      SuraModel obj = SuraModel(
        suraNameAR: SurasData.arabicAuranSuras[i],
        suraNameEN: SurasData.englishQuranSurahs[i],
        ayasCount: SurasData.AyaNumber[i],
        id: (i + 1).toString(),
      );
      dataList.add(obj);
    }
    return dataList;
  }
}
