import 'package:flutter/material.dart';
class AlignWidgets extends StatelessWidget {
  const AlignWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.blue
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Icon(
              Icons.person,
              size: 80,
              color: Colors.white,
            ),
          ),

          Align(
            alignment: Alignment.topRight,
              child: Padding(padding: EdgeInsets.all(20),

              child: Icon(
                Icons.settings_outlined,
                color: Colors.white,
                size: 28,
            ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
                padding: EdgeInsets.all(16),
              child: Text("My profile",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
