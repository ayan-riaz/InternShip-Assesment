import 'package:flutter/material.dart';
import 'package:internship_asessment/widgets/drawer_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      drawer:const DrawerWidget(),
      body: const Center(
        child: Text(
          'This is the Profile Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}