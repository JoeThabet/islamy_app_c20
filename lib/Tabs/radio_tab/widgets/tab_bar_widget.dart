import 'package:flutter/material.dart';
import 'package:islamy_app/common/widgtes/app_colors.dart';

class TabBarWidget extends StatefulWidget {

  int currentIndxTab;
  void Function(int) onIndexChange;

  TabBarWidget({
    super.key,
    required this.currentIndxTab,
    required this.onIndexChange,
  });

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState();
}

class _TabBarWidgetState extends State<TabBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Appcolors.blackColor.withAlpha(70),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  widget.currentIndxTab == 0;
                  widget.onIndexChange(widget.currentIndxTab);
                });
              },
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: widget.currentIndxTab == 0
                      ? Appcolors.goldColor
                      : Colors.transparent,
                ),
                child: Text(
                  "Radio",
                  style: TextStyle(
                    color: widget.currentIndxTab == 0
                        ? Appcolors.blackColor
                        : Appcolors.whiteColor,
                    fontSize: 16,
                    fontWeight: widget.currentIndxTab == 0 ? .normal : .bold,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  widget.currentIndxTab == 1;
                  widget.onIndexChange(widget.currentIndxTab);
                });
              },
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: widget.currentIndxTab == 1
                      ? Appcolors.goldColor
                      : Colors.transparent,
                ),
                child: Text(
                  "Reciters",
                  style: TextStyle(
                    color: widget.currentIndxTab == 1
                        ? Appcolors.blackColor
                        : Appcolors.whiteColor,
                    fontSize: 16,
                    fontWeight: widget.currentIndxTab == 1 ? .normal : .bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
