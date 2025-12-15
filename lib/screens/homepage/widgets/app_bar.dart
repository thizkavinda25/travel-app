import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text.rich(
          TextSpan(
            text: 'Hi Thizara👋🏻\n',
            style: GoogleFonts.poppins(
              fontSize: 25,
              fontWeight: FontWeight.w500,
            ),
            children: [
              TextSpan(
                text: 'Explore the world',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage(
            'https://encrypted-tbn0.gstatic.com/licensed-image?q=tbn:ANd9GcQ35HNsmUBRlUVvzbEVi6lkuNyg2YsZ_e4N3hmh36kTcre3qgv3auZGvqBgp8pwVX-G4HNmFRzr1qNzN9joNOC3Kmzd3sdkVUNpaJ5BfEVNSlM02qsw1aC4Fn3NVKd7qSjO4tBk0V9ta7-H&s=19',
          ),
        ),
      ],
    );
  }
}
