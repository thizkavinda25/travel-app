import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FilterPlace extends StatefulWidget {
  const FilterPlace({super.key});

  @override
  State<FilterPlace> createState() => _FilterPlaceState();
}

class _FilterPlaceState extends State<FilterPlace> {
  final tabBtns = ["Most Viewed", "Nearby", "Latest"];
  int tabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: tabBtns.map((e) {
        return GestureDetector(
          onTap: () {
            setState(() {
              tabIndex = tabBtns.indexOf(e);
            });
          },
          child: Container(
            width: 120,
            height: 40,
            decoration: BoxDecoration(
              color: tabIndex == tabBtns.indexOf(e)
                  ? const Color.fromARGB(255, 48, 48, 48)
                  : const Color.fromARGB(255, 252, 252, 252),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                e,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: tabIndex == tabBtns.indexOf(e)
                      ? const Color.fromARGB(255, 255, 255, 255)
                      : Colors.grey.shade900,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
