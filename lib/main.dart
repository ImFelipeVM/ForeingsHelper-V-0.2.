import 'package:flutter/material.dart';
import 'package:foreignshelper0_1/screens/homescreen.dart';

void main() {
  runApp(ForeignsHelper());
}

class ForeignsHelper extends StatelessWidget {
  const ForeignsHelper({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen()
    );
  }

}