// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../place_view.dart';

class TopCover extends StatelessWidget {
  const TopCover({super.key, required this.screenSize, required this.widget});

  final Size screenSize;
  final PlaceView widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenSize.width,
      height: screenSize.height * 0.53,
      padding: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
        image: DecorationImage(
          image: NetworkImage(widget.model.locationUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.grey.shade500.withOpacity(0.5),
                    child: Icon(
                      Icons.arrow_back_ios_sharp,
                      size: 18,
                      color: Colors.grey.shade300,
                    ),
                  ),
                ),
                CircleAvatar(
                  backgroundColor: Colors.grey.shade500.withOpacity(0.5),
                  child: Icon(
                    Icons.bookmark_add_outlined,
                    color: Colors.grey.shade300,
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: screenSize.width * 0.85,
                height: 80,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.model.placeName,
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Price',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey.shade200,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: Colors.grey.shade400,
                        ),
                        SizedBox(width: 5),
                        Text(
                          widget.model.country2,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey.shade200,
                          ),
                        ),
                        Spacer(),
                        Text(
                          '230',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            color: Colors.grey.shade200,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
