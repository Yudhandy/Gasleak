
import 'package:flutter/material.dart';
import 'package:gasleak_monitor/providers/sensor_data_provider.dart';
// import 'package:gasleak_monitor/screens/gasleak_monitor_screen.dart';
import 'package:gasleak_monitor/screens/sensor_data_widget.dart';
import 'package:provider/provider.dart';
// import 'providers/sensor_provider.dart';
// import 'screens/gasleak_monitor_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:gasleak_monitor/main_screen.dart';
import 'services/notification_service.dart';

void main () async{
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
await NotificationService().initNotification();

runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => SensorDataProvider(),
        ),
        // Add more providers here if needed
      ],

      child: MaterialApp(
        title: 'GasLeak Monitor',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          fontFamily: 'Serif',
        ),
        home: MainScreen(),
        ),

      );
  }
}