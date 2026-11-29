import 'package:flutter/material.dart';

class StackWidget extends StatelessWidget {
  const StackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Stack widget"),
      ),
      body: Center(
      child: Padding(
          padding: EdgeInsets.all(16),
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(3),
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle
              ),

              child: const CircleAvatar(
                  radius: 70,
                  backgroundImage: AssetImage('assets/images/image.jpg')
              ),
            ),
            Positioned(
              right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle
                  ),
                child: CircleAvatar(
              backgroundColor: Colors.blue,
                  radius: 18,
                  child: Icon(
                    Icons.edit,
                    color: Colors.white,
                  ),
            )
                )
                ),
            Stack(
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  child: Icon(Icons.notifications,
                    color: Colors.blue,
                    size: 90,
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: EdgeInsets.all(3),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Text("3",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight(500)
                      ),),
                    ),
                  ),
                )
              ],
            )
          ],
        )
    )
      )
    );
  }
}
