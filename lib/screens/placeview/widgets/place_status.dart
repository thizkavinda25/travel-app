import 'package:flutter/material.dart';

class PlaceStatus extends StatelessWidget {
  const PlaceStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade300,
              child: Icon(
                Icons.access_time_filled,
                color: Colors.grey.shade800,
                size: 18,
              ),
            ),
            SizedBox(width: 10),
            Text('8 Hours', style: TextStyle(fontSize: 16)),
          ],
        ),
        Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade300,
              child: Icon(Icons.cloud, color: Colors.grey.shade800, size: 18),
            ),
            SizedBox(width: 10),
            Text('16°C', style: TextStyle(fontSize: 16)),
          ],
        ),
        Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade300,
              child: Icon(Icons.star, color: Colors.grey.shade800, size: 18),
            ),
            SizedBox(width: 10),
            Text('4.5', style: TextStyle(fontSize: 16)),
          ],
        ),
      ],
    );
  }
}
