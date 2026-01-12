import 'package:flutter/material.dart';

class CustomTopBar extends StatelessWidget {
  const CustomTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 44,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/images/batbat.png', height: 20),
            Row(
              children: const [
                Icon(Icons.search, color: Colors.black),
                SizedBox(width: 12),
                Icon(Icons.favorite_border, color: Colors.black),
              ], 
            ),
          ],
        ),
      ),
    );
  }
}
