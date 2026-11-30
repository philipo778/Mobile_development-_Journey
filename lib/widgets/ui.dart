import 'package:flutter/material.dart';
class UiWidgeti extends StatelessWidget {
  const UiWidgeti({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(

        children: [
          Container(
        width: double.infinity,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.blue
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset('assets/images/image.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'TSh 1,500,000',
            style: TextStyle(fontSize: 40),
          ),
        )
        ],
      )
    );
  }
}
