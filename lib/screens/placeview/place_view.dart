// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:travel_app/models/place_model.dart';
import 'package:travel_app/screens/placeview/widgets/overview_details.dart';

import 'widgets/book_now_btn.dart' show BookNowBtn;
import 'widgets/place_status.dart';
import 'widgets/top_cover.dart';

class PlaceView extends StatefulWidget {
  const PlaceView({super.key, required this.model});

  final PlaceModel model;

  @override
  State<PlaceView> createState() => _PlaceViewState();
}

class _PlaceViewState extends State<PlaceView> {
  final infoTab = ['Overview', 'Details'];
  int infoTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            children: [
              TopCover(screenSize: screenSize, widget: widget),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14.0),
                child: Column(
                  children: [
                    OverviewDetails(),
                    SizedBox(height: 30),
                    PlaceStatus(),
                    SizedBox(height: 25),
                    Text(
                      textAlign: TextAlign.justify,
                      'Sigiriya or Sinhagiri is an ancient rock fortress located in the northern Matale District near the town of Dambulla in the Central Province, Sri Lanka. It is a site of historical and archaeological significance that is dominated by a massive column of granite approximately 180 m high.',
                    ),
                    SizedBox(height: 25),
                  ],
                ),
              ),
            ],
          ),
          BookNowBtn(screenSize: screenSize),
        ],
      ),
    );
  }
}
