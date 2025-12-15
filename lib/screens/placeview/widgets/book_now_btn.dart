
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BookNowBtn extends StatelessWidget {
  const BookNowBtn({
    super.key,
    required this.screenSize,
  });

  final Size screenSize;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: SafeArea(
        child: Container(
          width: screenSize.width * 0.8,
          height: 50,
          decoration: BoxDecoration(
            color: const Color.fromARGB(228, 0, 0, 0),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Book Now',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 16),
              Icon(Icons.bookmark_add_outlined, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
