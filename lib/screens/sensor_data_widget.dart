// lib/widgets/sensor_data_widget.dart

import 'package:flutter/material.dart';
import 'package:gasleak_monitor/widgets/sensor_item_widget.dart';
import 'package:provider/provider.dart';
import '../providers/sensor_data_provider.dart';
import '../utils/app_styles.dart';
import '../widgets/header_section_widget.dart';
import '../utils/date_time_utils.dart';
import '../services/notification_service.dart';

class SensorDataWidget extends StatefulWidget {
  const SensorDataWidget({super.key});

  @override
  State<SensorDataWidget> createState() => _SensorDataWidgetState();
}

class _SensorDataWidgetState extends State<SensorDataWidget> {
  bool _servoEnabled = false;

  @override
  void initState() {
    super.initState();
    DateTimeUtils.initialize();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SensorDataProvider>(
      builder: (context, provider, child) {
        // Loading State
        if (provider.isLoading) {
          return Container(
            height: 200,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(20),
            decoration: _buildContainerDecoration(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(
                  color: Color(0xFF00BF63),
                ),
                const SizedBox(height: 16),
                Text(
                  'Loading sensor data...',
                  style: AppStyles.getAncizarStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          );
        }

        // Error State
        if (provider.error != null) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(20),
            decoration: _buildContainerDecoration(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 48),
                const SizedBox(height: 12),
                Text(
                  'Firebase Error',
                  style: AppStyles.getAncizarStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  '${provider.error}',
                  style: AppStyles.getAncizarStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: provider.refreshData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00BF63),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Retry Connection',
                    style: AppStyles.getAncizarStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        String connectionStatus = provider.error == null ? 'Online' : 'Offline';
        Color statusColor = provider.error == null ? const Color(0xFF00BF63) : Colors.red;

        // Normal display
        return RefreshIndicator(

          onRefresh: provider.refreshData,
          color: const Color(0xFF00BF63),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Header Section
                StreamBuilder<String>(
                  stream: DateTimeUtils.dateTimeStream,
                  initialData: DateTimeUtils.currentDateTime,
                  builder: (context, snapshot) {
                    String formattedDateTime = snapshot.data ?? '';

                    return HeaderSectionWidget(
                      topCenterWidget: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          const Icon(
                            Icons.gas_meter,
                            color: Color(0xFF00BF63),
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Gasleak',
                            style: AppStyles.getAncizarStyle(
                              fontSize: 16,
                              color: const Color(0xFF00BF63),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            'v1.1',
                            style: AppStyles.getAncizarStyle(
                              fontSize: 14,
                              color: const Color(0xFF00BF63),
                              fontWeight: FontWeight.w500,
                            ),
                          )
                        ],
                      ),
                      mainIconData: Icons.gas_meter,
                      mainIconColor: const Color(0xFF00BF63),
                      mainIconBorderColor: const Color(0xFF00BF63),
                      welcomeText: 'Welcome',
                      connectionStatusText: connectionStatus,
                      connectionStatusColor: statusColor,
                      dateTimeString: formattedDateTime,
                    );
                  },
                ),

                const SizedBox(height: 20),



                // Original Sensor data section
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        offset: const Offset(0, 2),
                        blurRadius: 4,
                        spreadRadius: -1,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        offset: const Offset(0, 8),
                        blurRadius: 16,
                        spreadRadius: -4,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        offset: const Offset(0, 4),
                        blurRadius: 8,
                        spreadRadius: -2,
                      ),
                      BoxShadow(
                        color: Colors.white.withOpacity(0.9),
                        offset: const Offset(0, -1),
                        blurRadius: 2,
                        spreadRadius: 0,
                      ),
                    ],
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.06),
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: SensorItemWidget(
                              icon: Icons.cloud_outlined,
                              value: provider.ch4Value.toStringAsFixed(0),
                              unit: 'ppm',
                              iconColor: const Color(0xFF00BF63),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SensorItemWidget(
                              icon: Icons.local_fire_department_outlined,
                              value: provider.apiValue ? "Terdeteksi" : "Normal",
                              unit: '',
                              iconColor: const Color(0xFF00BF63),
                              valueColor: provider.apiValue ? Colors.red : const Color(0xFF00BF63),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.sensors,
                            color: Color(0xFF00BF63),
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Realtime Sensors',
                            style: AppStyles.getAncizarStyle(
                              fontSize: 12,
                              color: const Color(0xFF9E9E9E),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 20),


                // Status indicators section
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: _buildContainerDecoration(),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatusIndicator(
                              "Gas",
                              provider.ch4Value,
                              Icons.cloud_outlined,
                              true,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildStatusIndicator(
                              "Fire",
                              provider.apiValue,
                              Icons.local_fire_department_outlined,
                              false,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.warning_amber_outlined,
                            color: Color(0xFF00BF63),
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Status Indicator',
                            style: AppStyles.getAncizarStyle(
                              fontSize: 12,
                              color: const Color(0xFF9E9E9E),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // NEW: Weight Chart & Servo Control Section
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: _buildContainerDecoration(),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          // Weight Chart Circle
                          Expanded(
                            child: _buildWeightChart(context),
                          ),
                          const SizedBox(width: 20),
                          // Servo Control
                          Expanded(
                            child: _buildServoControl(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.control_camera,
                            color: Color(0xFF00BF63),
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Control Panel',
                            style: AppStyles.getAncizarStyle(
                              fontSize: 12,
                              color: const Color(0xFF9E9E9E),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                _buildFooter(),

              ],
            ),
          ),
        );
      },
    );
  }


  // Widget Weight Chart (langsung pakai provider)
  Widget _buildWeightChart(BuildContext context) {
    return Consumer<SensorDataProvider>(
      builder: (context, sensorProvider, _) {
        // Ambil data langsung dari provider
        final gasPercentage = sensorProvider.gasPercentage;
        final gasContent = sensorProvider.gasContent;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.scale,
                color: Color(0xFF00BF63),
                size: 24,
              ),
              const SizedBox(height: 8),

              Text(
                'Berat Isi GAS',
                style: AppStyles.getAncizarStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              // Circular chart
              SizedBox(
                width: 70,
                height: 70,
                child: Stack(
                  children: [
                    // Background
                    Center(
                      child: SizedBox(
                        width: 70,
                        height: 70,
                        child: CircularProgressIndicator(
                          value: 1.0,
                          strokeWidth: 8,
                          backgroundColor: Colors.grey.withOpacity(0.2),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.grey.withOpacity(0.2),
                          ),
                        ),
                      ),
                    ),
                    // Progress
                    Center(
                      child: SizedBox(
                        width: 70,
                        height: 70,
                        child: CircularProgressIndicator(
                          value: gasPercentage, // ✅ langsung dari provider
                          strokeWidth: 8,
                          backgroundColor: Colors.transparent,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF00BF63),
                          ),
                        ),
                      ),
                    ),

                    // Persentase teks di tengah
                    Center(
                      child: Text(
                        '${(gasPercentage * 100).toInt()}%',
                        style: AppStyles.getDigitalClockStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Nilai berat isi gas (kg)
              Text(
                '${(gasContent / 1000).toStringAsFixed(2)} kg',
                style: AppStyles.getDigitalClockStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        );
      },
    );
  }




  // NEW: Servo Control Widget
  Widget _buildServoControl() {
    final provider = Provider.of<SensorDataProvider>(context, listen: false);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Servo icon
          const Icon(
            Icons.settings_remote,
            color: Color(0xFF00BF63),
            size: 24,
          ),
          const SizedBox(height: 8),

          // Title
          Text(
            'Kontrol Servo',
            style: AppStyles.getAncizarStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),


          // Toggle Switch
          Transform.scale(

          scale: 1.2,
            child: Switch(
              value: provider.servoEnabled,
              onChanged: (bool value) {
                provider.setServoState(value); // Fungsi untuk update Firebase
              },
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFF00BF63),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.grey.withOpacity(0.3),
            ),
          ),
          const SizedBox(height: 20),

          // Status text
          Text(
            provider.servoEnabled == true ? 'ON' : 'OFF',
            style: AppStyles.getDigitalClockStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: provider.servoEnabled ? const Color(0xFF00BF63) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }


  // Existing methods remain the same...
  Widget _buildSensorItem({
    required IconData icon,
    required String value,
    required String unit,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 32,
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value,
                style: AppStyles.getDigitalClockStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: ' $unit',
                style: AppStyles.getDigitalClockStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusIndicator(String title, dynamic value, IconData icon, bool isGas) {
    String status = isGas ? _getGasStatus(value) : _getFireStatus(value);
    Color color = _getStatusColor(status);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: AppStyles.getAncizarStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Icon(
            icon,
            color: color,
            size: 40,
          ),
          const SizedBox(height: 12),
          Text(
            status,
            style: AppStyles.getAncizarStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Column(
        children: [
          const Divider(),
          const SizedBox(height: 8),
          Text(
            'Gas Leak Monitoring System v1.0',
            style: AppStyles.getAncizarStyle(
              color: Colors.black,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '© ${DateTime.now().year} Safety Solutions',
            style: AppStyles.getAncizarStyle(
              color: Colors.black38,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _buildContainerDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          offset: const Offset(0, 2),
          blurRadius: 8,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          offset: const Offset(0, 4),
          blurRadius: 16,
          spreadRadius: 0,
        ),
      ],
    );
  }

  String _getGasStatus(double metana) {
    if (metana >= 5000) return "Bahaya";
    if (metana >= 1000) return "Warning";
    return "Normal";
  }

  String _getFireStatus(dynamic api) {
    return api == true ? "Bahaya" : "Normal";
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "Bahaya":
        return Colors.red;
      case "Warning":
        return Colors.orange;
      case "Normal":
        return const Color(0xFF00BF63);
      default:
        return const Color(0xFF00BF63);
    }
  }
}