import 'package:flutter/material.dart';
import 'package:islamy_app/Tabs/radio_tab/radioTabProvider/radio_provider.dart';
import 'package:islamy_app/Tabs/radio_tab/widgets/radio_item.dart';
import 'package:islamy_app/Tabs/radio_tab/widgets/tab_bar_widget.dart';
import 'package:islamy_app/gen/assets.gen.dart';
import 'package:provider/provider.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RadioProvider()..getRadios(),
      child: Consumer<RadioProvider>(
        builder: (context, Provider, _) {
          return Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.lib.assets.images.radioBg.path),
                fit: BoxFit.cover,
              ),
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(Assets.lib.assets.images.imgHeader.path),
                    TabBarWidget(
                      onIndexChange: (val) {
                        Provider.chnageCurrentIndex(val);
                      },
                      currentIndxTab: Provider.currentTabIndex,
                    ),
                    SizedBox(height: 10),
                    if(Provider.isLoading)...[
                      Center(child: CircularProgressIndicator(),)
                    ]
                    else if(Provider.radios.isEmpty)...[Text('No Radios to show')],
                    Expanded(
                      child: ListView.separated(
                        itemBuilder: (context, index) => RadioItem(radio: Provider.radios[index],),
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 12),
                        itemCount: Provider.radios.length,
                        
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
