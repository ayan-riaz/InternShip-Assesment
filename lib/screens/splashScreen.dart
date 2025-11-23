import 'dart:async';

import 'package:flutter/material.dart';
import 'package:internship_asessment/widgets/tabs.dart';

class Splashscreen extends StatefulWidget{
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}
class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx)=>const Tabs()));
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(color: Colors.blue),
        child: const Center(
          child: Icon(
            Icons.shopping_bag,
            size: 150,
          ),
        ),
      ),
    );
  }
}