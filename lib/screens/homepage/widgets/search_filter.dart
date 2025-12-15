

import 'package:flutter/material.dart';

class SearchFilter extends StatelessWidget {
  const SearchFilter({
    super.key,
    required this.screenSize,
  });

  final Size screenSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 15, right: 15),
      width: screenSize.width,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 1, color: Colors.grey),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          SizedBox(
            width: (screenSize.width * 0.7),
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hint: Text(
                  'Search Places',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
          Spacer(),
          Container(
            width: 1,
            height: 30,
            color: Colors.grey.shade400,
          ),
          SizedBox(width: 10),
          Icon(Icons.filter_list, size: 30),
        ],
      ),
    );
  }
}
