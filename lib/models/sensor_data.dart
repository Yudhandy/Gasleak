import 'package:flutter/material.dart';
class SensorData {
  final double metana;
  final bool api;
  final DateTime timestamp;

  SensorData({
    required this.metana,
    required this.api,
    required this.timestamp,
  });

  // Kondisi bahaya berdasarkan requirements Anda
  bool get isDangerous => metana >= 1000 || api == true;

  bool get isGasLeak => metana > 800 || api == false;

  bool get isFireDetected => api == true || metana < 800;

  String get dangerLevel {
    if (metana > 5000 || api == true) return 'CRITICAL';
    if (metana > 3000) return 'HIGH';
    if (metana > 1000) return 'MEDIUM';
    return 'SAFE';
  }

  String get gasStatus {
    if (metana > 1000) return "Bahaya";
    if (metana > 400) return "Warning";
    return "Normal";
  }

  String get fireStatus {
    return api == true ? "Bahaya" : "Normal";
  }

  factory SensorData.fromFirebase(Map<String, dynamic> data) {
    return SensorData(
      metana: (data['Metana'] as num?)?.toDouble() ?? 0.0,
      api: data['Api'] == true,
      timestamp: DateTime.now(),
    );
  }


  @override
  String toString() {
    return 'Metana: $metana ppm, Api: $api, Status: $dangerLevel, Waktu: ${timestamp.toIso8601String()}';
  }
  // print(SensorData.toString());

}