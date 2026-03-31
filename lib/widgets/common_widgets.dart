import 'package:flutter/material.dart';

Widget buildAbstractLogo({required double size}) {
  return Icon(Icons.grain_rounded, size: size, color: Color(0xFFC0C0C0));
}

Widget buildHeader(String title) {
  return Container(
    height: 280,
    width: double.infinity,
    decoration: BoxDecoration(
      color: Color(0xffc10a81),
      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(100)),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 40),
        buildAbstractLogo(size: 80),
        SizedBox(height: 10),
        Text(title, style: TextStyle(color: Colors.white, fontSize: 24)),
      ],
    ),
  );
}

Widget buildButton(String text, VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    height: 55,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xffc10a81),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      onPressed: onPressed,
      child: Text(text, style: TextStyle(color: Colors.white, fontSize: 18)),
    ),
  );
}
