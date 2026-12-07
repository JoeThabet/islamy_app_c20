import 'package:flutter/material.dart';
import 'package:islamy_app/Tabs/radio_tab/apis/radio_api.dart';
import 'package:islamy_app/Tabs/radio_tab/models/radio_response.dart';
import 'package:audioplayers/audioplayers.dart';

class RadioProvider extends ChangeNotifier {
  int currentTabIndex = 0;
  int? currentID;
  int? currentVolume = 1;
  final RadioApi _radioApi = RadioApi();
  List<RadioModel> radios = [];
  bool isLoading = false;
  final AudioPlayer _audioPlayer = AudioPlayer();

  void chnageCurrentIndex(int val) {
    currentTabIndex = val;
    notifyListeners();
  }

  Future<void> getRadios() async {
    try {
      isLoading = true;
      notifyListeners();
      radios = await _radioApi.getRadios();
      notifyListeners();
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void play(int? id, String? url) async {
    currentID = id;
    await _audioPlayer.play(UrlSource(url!));
    currentVolume = 1;
    notifyListeners();
  }

  void pasue() {
    currentID = null;
    _audioPlayer.pause;
    _audioPlayer.setVolume(1);
    currentVolume = 1;
    notifyListeners();
  }

  void mute(int? id) {
    if (currentID == id) {
      if (currentVolume == 1) {
        _audioPlayer.setVolume(0);
        currentVolume = 0;
      } else {
        _audioPlayer.setVolume(1);
        currentVolume = 1;
      }
      notifyListeners();
    }
  }
}
