import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/screens/splashScreen.dart';

void main() {
  runApp(const ProviderScope(child: Myapp()));
}

const maincolor = Colors.blue;

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Splashscreen(),
    );
  }
}
