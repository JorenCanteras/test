import 'package:flutter/material.dart';

class MilestoneScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Milestone',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFFffc914),
        centerTitle: true,
        iconTheme: IconThemeData(
          size: 30,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        toolbarHeight: 70,
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: Text('Milestone Screen'),
      ),
    );
  }
}
