import 'package:dio/dio.dart';
import 'package:islamy_app/Tabs/radio_tab/models/radio_response.dart';
import 'package:pretty_dio_logger/src/pretty_dio_logger.dart';

class RadioApi {
  final Dio _dio = Dio();
  RadioApi() {
      _dio.interceptors.add(PrettyDioLogger());

  }

  Future<List<RadioModel>> getRadios() async {
    try {
      var response = await _dio.get(
        'https://www.mp3quran.net/api/v3/radios?language=eng',
      );
      if (response.statusCode == 200) {
        return RadioResponse.fromJson(response.data).radios ?? [];
      }
    } catch (e) {
      print(e.toString());
    }
    return [];
  }
}
