import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import '../models/sensor_data.dart';
import '../services/notification_service.dart';

class SensorDataProvider with ChangeNotifier {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref().child('SensorsData');
  final NotificationService _notificationService = NotificationService();

  // State
  double _ch4Value = 0.0;
  bool _apiValue = false;
  double _weightValue = 0.0;
  bool _servoEnabled = false;
  bool _isLoading = true;
  String? _error;
  StreamSubscription<DatabaseEvent>? _subscription;


  // Notification control
  bool _notificationsEnabled = true;
  DateTime? _lastNotificationTime;
  bool _lastGasLeakState = false;
  bool _lastFireState = false;

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get ch4Value => _ch4Value;
  bool get apiValue => _apiValue;
  double? get weightValue => _weightValue;
  bool get servoEnabled => _servoEnabled;
  String? get apiStatusText => _apiValue ? "Terdeteksi" : "Aman";
  bool get notificationsEnabled => _notificationsEnabled;

  // Danger status getters
  bool get isDangerous => _ch4Value > 5000 || _apiValue == true;
  bool get isGasLeak => _ch4Value > 5000;
  bool get isFireDetected => _apiValue == true;
  String get dangerLevel {
    if (_ch4Value > 5000 || _apiValue == true) return 'CRITICAL';
    if (_ch4Value > 3000) return 'HIGH';
    if (_ch4Value > 2000) return 'MEDIUM';
    return 'SAFE';
  }

  SensorDataProvider() {
    _listenToSensorData();
  }

  //data buat gas
  double _rawWeight = 0.0;

  // Nilai kalibrasi (bisa kamu ubah sesuai hasil pengukuran)
  final double emptyWeight = 4966.0; // gram (tabung kosong)
  final double fullWeight = 7966.0;  // gram (tabung penuh)
  void updateWeight(double newWeight) {
    _rawWeight = newWeight;
    notifyListeners();
  }

  // Berat isi gas (gram)
  double get gasContent {
    return (_rawWeight - emptyWeight).clamp(0.0, fullWeight - emptyWeight);
  }

  // Persentase isi gas (0.0 – 1.0)
  double get gasPercentage {
    return (gasContent / (fullWeight - emptyWeight)).clamp(0.0, 1.0);
  }

  // Berat tabung + isi gas (kalau mau tetap dipakai)
  double get totalWeight => _rawWeight;

  void _listenToSensorData() {
    _subscription = _dbRef.onValue.listen(
          (event) {
        final snap = event.snapshot;
        if (snap.value != null && snap.value is Map) {
          final data = Map<String, dynamic>.from(snap.value as Map);

          // Update nilai
          final newCh4Value = (data['Metana'] as num?)?.toDouble() ?? 0.0;
          final newApiValue = data['Api'] == true;
          final newWeight = (data['Berat'] as num?)?.toDouble() ?? 0.0;
          _weightValue = newWeight;
          updateWeight(newWeight);

          final newServo = data['Servo'] == true;

          // Cek apakah ada perubahan status bahaya
          _checkDangerConditions(newCh4Value, newApiValue);

          _ch4Value = newCh4Value;
          _apiValue = newApiValue;
          _weightValue = newWeight;
          _servoEnabled = newServo;
          _error = null;
        } else {
          _error = 'No data available';
          _ch4Value = 0.0;
          _apiValue = false;
          _weightValue = 0.0;
        }
        _isLoading = false;
        notifyListeners();
      },
      onError: (e) {
        _error = 'Database error: $e';
        _ch4Value = 0.0;
        _apiValue = false;
        _weightValue = 0.0;
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<void> _checkDangerConditions(double newCh4Value, bool newApiValue) async {
    if (!_notificationsEnabled) return;

    final now = DateTime.now();

    // Cooldown 30 detik untuk mencegah spam notifikasi
    if (_lastNotificationTime != null &&
        now.difference(_lastNotificationTime!).inSeconds < 30) {
      return;
    }

    final sensorData = SensorData(
      metana: newCh4Value,
      api: newApiValue,
      timestamp: now,
    );

    bool shouldNotify = false;

    // Cek kondisi gas leak (CH4 > 800)
    if (newCh4Value > 4000 && !_lastGasLeakState) {
      await _notificationService.showDangerNotification(sensorData);
      shouldNotify = true;
      if (kDebugMode) {
        print('🚨 Gas leak detected! CH4: $newCh4Value ppm');
      }
    }

    // Cek kondisi api
    if (newApiValue && !_lastFireState) {
      await _notificationService.showDangerNotification(sensorData);
      shouldNotify = true;
      if (kDebugMode) {
        print('🔥 Fire detected!');
      }
    }

    // Cek kondisi warning (CH4 > 700 tapi < 800)
    if (newCh4Value > 700 && newCh4Value <= 800 && _ch4Value <= 700) {
      await _notificationService.showWarningNotification(sensorData);
      shouldNotify = true;
      if (kDebugMode) {
        print('⚠️ Warning: High gas level detected! CH4: $newCh4Value ppm');
      }
    }

    if (shouldNotify) {
      _lastNotificationTime = now;
    }

    // Update state tracking
    _lastGasLeakState = newCh4Value > 800;
    _lastFireState = newApiValue;



  }

  Future<void> refreshData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final snap = await _dbRef.get();
      if (snap.value != null && snap.value is Map) {
        final data = Map<String, dynamic>.from(snap.value as Map);
        _ch4Value = (data['Metana'] as num?)?.toDouble() ?? 0.0;
        _apiValue = data['Api'] == true;
        _weightValue = (data['Berat'] as num?)?.toDouble() ?? 0.0;
      } else {
        _error = 'No data available';
        _ch4Value = 0.0;
        _apiValue = false;
        _weightValue = 0.0;
      }
    } catch (e) {
      _error = 'Error fetching data: $e';
      _ch4Value = 0.0;
      _apiValue = false;
      _weightValue = 0.0;
    }

    _isLoading = false;
    notifyListeners();
  }

  //control servo
  Future<void> setServoState(bool enabled) async {
    try {
      await _dbRef.update({'Servo': enabled});
      _servoEnabled = enabled;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print("Gagal mengubah status servo: $e");
      }
    }
  }



  // Notification control methods
  void toggleNotifications() {
    _notificationsEnabled = !_notificationsEnabled;
    notifyListeners();
  }

  void enableNotifications() {
    _notificationsEnabled = true;
    notifyListeners();
  }

  void disableNotifications() {
    _notificationsEnabled = false;
    notifyListeners();
  }

  // Test notification methods
  // Future<void> testDangerNotification() async {
  //   await _notificationService.testDangerNotification();
  // }
  //
  // Future<void> testFireNotification() async {
  //   await _notificationService.testFireNotification();
  // }
  //
  // Future<void> testMultipleDangerNotification() async {
  //   await _notificationService.testMultipleDangerNotification();
  // }

  void stopListening() {
    _subscription?.cancel();
    _subscription = null;
  }

  void startListening() {
    if (_subscription == null) {
      _isLoading = true;
      notifyListeners();
      _listenToSensorData();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}