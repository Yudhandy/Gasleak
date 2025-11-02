// lib/widgets/status_indicator_widget.dart
import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

class StatusIndicatorWidget extends StatelessWidget {
  final String title;
  final String status;
  final IconData icon;
  final dynamic value;
  final String? unit;

  const StatusIndicatorWidget({
    super.key,
    required this.title,
    required this.status,
    required this.icon,
    this.value,
    this.unit,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor = AppStyles.getStatusColor(status);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: AppStyles.getStatusIndicator3DDecoration(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Title
          Text(
            title,
            style: AppStyles.getAncizarStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // Icon
          Icon(
            icon,
            color: Color(0xFF8B9DC3),
            size: 32,
          ),
          const SizedBox(height: 12),

          // Status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Color(0xFF8B9DC3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              status,
              style: AppStyles.getAncizarStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8B9DC3),
              ),
            ),
          ),

          // Value if provided
          if (value != null) ...[
            const SizedBox(height: 8),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: value is double ? value.toStringAsFixed(1) : value.toString(),
                    style: AppStyles.getAncizarStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  if (unit != null)
                    TextSpan(
                      text: ' $unit',
                      style: AppStyles.getAncizarStyle(
                        fontSize: 12,
                        color: AppStyles.textGrey,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}