import 'package:flutter/material.dart';
class SimpleProfileCard extends StatelessWidget {
  const SimpleProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, '/task');
          },
          child: const Icon(Icons.skip_next),
        ),
      body: Padding(padding: EdgeInsets.all(16),
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.grey[50]
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage('assets/images/image.jpg'),
                    ),
                    SizedBox(height: 16),
                    Text("Phililancer",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black
                      ),
                    )
                  ],
                ),
                ),
              ),

            Align(
              alignment: Alignment.center,
              child: Padding(padding: EdgeInsets.all(24),
              child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.stream_rounded,
                        color: Colors.grey,
                      ),

                      Text(
                        "12",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black
                        ),
                      ),

                      Text("Activity",
                      style: TextStyle(
                        fontSize: 16,
                          color: Colors.black
                      ),
                      ),

                      Text("Streak",
                        style: TextStyle(
                          fontSize: 16,
                            color: Colors.black
                        ),
                      ),
                    ],
                  ),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.access_time_sharp,
                        color: Colors.grey,
                      ),

                      Text(
                        "485",
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      Text("Workout",
                        style: TextStyle(
                          fontSize: 16,
                            color: Colors.black
                        ),
                      ),

                      Text("Minutes",
                        style: TextStyle(
                          fontSize: 16,
                            color: Colors.black
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.sports_gymnastics,
                        color: Colors.grey,
                      ),

                      Text(
                        "12",
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          color: Colors.black
                        ),
                      ),

                      Text("Completed",
                        style: TextStyle(
                          fontSize: 16,
                            color: Colors.black
                        ),
                      ),

                      Text("Workout",
                        style: TextStyle(
                          fontSize: 16,
                            color: Colors.black
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Padding(padding: EdgeInsets.all(10),
                child: Icon(
                  Icons.workspace_premium_sharp,
                  color: Colors.blue,
                  size: 28,
                ),
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Padding(padding: EdgeInsets.all(10),
                child: Icon(
                  Icons.settings_outlined,
                  color: Colors.black,
                ),
              ),
            )
          ],
        ),
      ),
    )
    );
  }
}
