// lib/screens/main_screen.dart
import 'package:flutter/material.dart';
import 'package:gasleak_monitor/screens/sensor_data_widget.dart';
import 'package:gasleak_monitor/widgets/profile_drawer_widget.dart';


class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EDF7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          "GasLeak",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      drawer: const Drawer(
        child: ProfileDrawerWidget(),
      ),
      body: const SafeArea(
        child: SensorDataWidget(),
      ),
    );
  }
}