import 'package:flutter/material.dart';
import 'package:travel_app/screens/homepage/widgets/app_bar.dart';
import 'package:travel_app/screens/homepage/widgets/filter_place.dart';
import 'package:travel_app/services/place_data.dart';

import 'widgets/bottom_nav.dart';
import 'widgets/place_card.dart';
import 'widgets/popular_places.dart';
import 'widgets/search_filter.dart';

class MainHome extends StatefulWidget {
  const MainHome({super.key});

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNav(screenSize: screenSize),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeAppBar(),
                SizedBox(height: 30),
                SearchFilter(screenSize: screenSize),
                SizedBox(height: 25),
                PopularPlaces(),
                SizedBox(height: 25),
                FilterPlace(),
                SizedBox(height: 40),
                PlaceCard(screenSize: screenSize, data: PlaceData()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
