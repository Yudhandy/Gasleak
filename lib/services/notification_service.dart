import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/sensor_data.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final _notificationsPlugin = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  Future<void> initNotification() async {
    if (_isInitialized) return;

    const androidInitializationSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const iosInitializationSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    await _requestPermissions();
    _isInitialized = true;
  }

  Future<void> _requestPermissions() async {
    await Permission.notification.request();

    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }
  }

  Future<void> _onNotificationTapped(NotificationResponse response) async {
    print('Notification tapped: ${response.payload}');
  }

  Future<void> showDangerNotification(SensorData sensorData) async {
    String title = '';
    String body = '';

    // Kondisi berdasarkan prioritas bahaya
    // if (sensorData.isDangerous) {
    //   title = '🚨 BAHAYA GANDA - EVAKUASI SEGERA!';
    //   body = 'Gas bocor ${sensorData.metana.toStringAsFixed(1)} ppm & Api terdeteksi!\nSegera tinggalkan area dan hubungi petugas!';
    // } else
      if (sensorData.isFireDetected && sensorData.api== true) {
      title = '🔥 BAHAYA API TERDETEKSI!';
      body = 'Sensor flame mendeteksi api!${sensorData.api ? "Terdeteksi" : "Tidak Terdeteksi"}\nSegera lakukan tindakan darurat!';
    } else if (sensorData.isGasLeak && sensorData.metana > 4000) {
      title = '⚠️ BAHAYA GAS BOCOR!';
      body = 'Level CH4/Metana: ${sensorData.metana.toStringAsFixed(1)} ppm\nBatas aman terlampaui! Segera evakuasi!';
    }

    final AndroidNotificationDetails androidNotificationDetails =
    AndroidNotificationDetails(
      'danger_channel',
      'Sensor Danger Alerts',
      channelDescription: 'Notifikasi untuk kondisi bahaya dari sensor gas dan api',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      vibrationPattern: Int64List.fromList([0, 1000, 500, 1000, 500, 1000]),
      color: const Color.fromARGB(255, 255, 0, 0),
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      styleInformation: BigTextStyleInformation(
        body,
        htmlFormatBigText: true,
        contentTitle: title,
        htmlFormatContentTitle: true,
      ),
      actions: <AndroidNotificationAction>[
        const AndroidNotificationAction(
          'acknowledge',
          'Acknowledge',
          showsUserInterface: true,
        ),
        const AndroidNotificationAction(
          'emergency',
          'Emergency',
          showsUserInterface: true,
        ),
      ],
    );

    const DarwinNotificationDetails iosNotificationDetails =
    DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      sound: 'default',
      interruptionLevel: InterruptionLevel.critical,
    );

    final NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );

    await _notificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      notificationDetails,
      payload: 'danger:${sensorData.metana}:${sensorData.api}',
    );
  }

  Future<void> showWarningNotification(SensorData sensorData) async {
    final AndroidNotificationDetails androidNotificationDetails =
    AndroidNotificationDetails(
      'warning_channel',
      'Sensor Warning Alerts',
      channelDescription: 'Notifikasi peringatan dari sensor gas',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      vibrationPattern: Int64List.fromList([0, 500, 250, 500]),
      color: const Color.fromARGB(255, 255, 152, 0),
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
    );

    const DarwinNotificationDetails iosNotificationDetails =
    DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      sound: 'default',
    );

    final NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );

    await _notificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 800,
      '⚠️ PERINGATAN - Gas Level Tinggi',
      'Level CH4/Metana: ${sensorData.metana.toStringAsFixed(1)} ppm\nWaspada! Mendekati batas bahaya.',
      notificationDetails,
      payload: 'warning:${sensorData.metana}',
    );
  }

  // Method untuk menentukan jenis notifikasi yang akan ditampilkan
  Future<void> checkAndShowNotification(SensorData sensorData) async {
    // Prioritas: isDangerous > isFireDetected (api true) > isGasLeak (metana > 800)
    if (sensorData.isDangerous) {
      await showDangerNotification(sensorData);
    } else if (sensorData.isFireDetected && sensorData.api) {
      await showDangerNotification(sensorData);
    } else if (sensorData.isGasLeak && sensorData.metana > 800) {
      await showDangerNotification(sensorData);
    } else if (sensorData.dangerLevel == 'MEDIUM' || sensorData.dangerLevel == 'HIGH') {
      await showWarningNotification(sensorData);
    }
  }

  // Method untuk testing notifikasi
  Future<void> testDangerNotification() async {
    final testData = SensorData(
      metana: 1100, // > 1000 untuk trigger isDangerous
      api: true,
      timestamp: DateTime.now(),
    );
    await showDangerNotification(testData);
  }

  Future<void> testFireNotification() async {
    final testData = SensorData(
      metana: 400,
      api: true, // trigger isFireDetected dengan api true
      timestamp: DateTime.now(),
    );
    await showDangerNotification(testData);
  }

  Future<void> testGasLeakNotification() async {
    final testData = SensorData(
      metana: 900, // > 800 untuk trigger isGasLeak
      api: false,
      timestamp: DateTime.now(),
    );
    await showDangerNotification(testData);
  }

  Future<void> testWarningNotification() async {
    final testData = SensorData(
      metana: 600, // untuk trigger MEDIUM level
      api: false,
      timestamp: DateTime.now(),
    );
    await showWarningNotification(testData);
  }
}