import 'package:flutter/material.dart';

class OverviewDetails extends StatefulWidget {
  const OverviewDetails({super.key});

  @override
  State<OverviewDetails> createState() => _OverviewDetailsState();
}

class _OverviewDetailsState extends State<OverviewDetails> {
  final infoTab = ['Overview', 'Details'];
  int infoTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: infoTab.map((e) {
        return GestureDetector(
          onTap: () {
            setState(() {
              infoTabIndex = infoTab.indexOf(e);
            });
          },
          child: Text(
            e,
            style: TextStyle(
              fontSize: infoTabIndex == infoTab.indexOf(e) ? 18 : 16,
              color: infoTabIndex == infoTab.indexOf(e)
                  ? Colors.black
                  : const Color.fromARGB(255, 179, 179, 179),
              fontWeight: infoTabIndex == infoTab.indexOf(e)
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        );
      }).toList(),
    );
  }
}
