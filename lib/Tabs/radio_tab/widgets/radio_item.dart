import 'package:flutter/material.dart';
import 'package:islamy_app/Tabs/radio_tab/models/radio_response.dart';
import 'package:islamy_app/Tabs/radio_tab/radioTabProvider/radio_provider.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';
import 'package:islamy_app/gen/assets.gen.dart';
import 'package:provider/provider.dart';

class RadioItem extends StatelessWidget {
  final RadioModel radio;
  const RadioItem({super.key, required this.radio});

  @override
  Widget build(BuildContext context) {
    RadioProvider radioProvider = Provider.of<RadioProvider>(context);
    // ignore: unused_local_variable
    Size size = MediaQuery.sizeOf(context);
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(vertical: 12),
      height: 133,
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.contain,
          image: AssetImage(Assets.lib.assets.images.recitersInterface.path),
        ),
        borderRadius: BorderRadius.circular(20),
        shape: BoxShape.rectangle,
        color: Appcolors.goldColor,
      ),
      child: Column(
        children: [
          Text(
            radio.name ?? "null",
            style: TextStyle(
              color: Appcolors.blackColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  if (radioProvider.currentID == radio.id) {
                    radioProvider.pasue();
                  } else {
                    radioProvider.play(radio.id, radio.url);
                  }
                },

                icon: Icon(
                  radioProvider.currentID == radio.id
                      ? Icons.pause
                      : Icons.play_arrow,
                  color: Appcolors.blackColor,
                  size: 40,
                ),
              ),
              IconButton(
                onPressed: () {
                  radioProvider.mute(radio.id);
                },
                icon: Icon(
                  radioProvider.currentID == radio.id
                      ? radioProvider.currentVolume == 1
                            ? Icons.volume_up
                            : Icons.volume_mute
                      : Icons.volume_up,
                  color: Appcolors.blackColor,
                  size: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
