import 'package:flutter/material.dart';

class GreetingWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Hello, World!',
        style: TextStyle(fontSize: 24, color: Colors.blue),
      ),
    );
  }
}
