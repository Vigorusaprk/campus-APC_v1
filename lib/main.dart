import 'package:campus_apc_v1/main%20screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Campus_apc());
}

class Campus_apc extends StatelessWidget {
  const Campus_apc({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       home:  MainScreen(),
    );
  }
}