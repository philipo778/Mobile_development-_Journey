import 'package:flutter/material.dart';

class StackWidgets extends StatelessWidget {
  const StackWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.all(16),
      child: Container(
        height: 200,
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                  'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
                  fit: BoxFit.cover,
                )
            ),
            ),
            Positioned.fill(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.4),
                )
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Icon(Icons.favorite,color: Colors.red),
            ),
            Positioned(
              left: 16,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Explore more",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                    ),
                    ),
                    Text("Find your new Adventure",
                      style: TextStyle(
                          fontSize: 15,
                          color: Colors.white
                      ),
                    )
                  ],
                )
            )
          ],
        ),
      ),
    );
  }
}
