// lib/widgets/header_section_widget.dart
import 'package:flutter/material.dart';
import '../utils/app_styles.dart'; // Pastikan path ini benar

class HeaderSectionWidget extends StatelessWidget {
  final String? topLeftText;
  final Widget? topCenterWidget;
  final Widget? topRightWidget;

  final IconData mainIconData;
  final Color mainIconColor;
  final Color mainIconBorderColor;
  final double mainIconSize;
  final double mainIconContainerSize;
  final double mainIconBorderWidth;

  final String welcomeText;

  final String connectionStatusText; // "Online", "Offline"
  final Color connectionStatusColor;  // Warna untuk titik status
  final String dateTimeString;       // String tanggal dan waktu yang sudah diformat ("30 May 2025 - 19:03")

  const HeaderSectionWidget({
    super.key,
    this.topLeftText,
    this.topCenterWidget,
    this.topRightWidget,
    required this.mainIconData,
    this.mainIconColor = const Color(0xFF00BF63),
    this.mainIconBorderColor = const Color(0xFF00BF63),
    this.mainIconSize = 40.0,
    this.mainIconContainerSize = 80.0,
    this.mainIconBorderWidth = 3.0,
    required this.welcomeText,
    required this.connectionStatusText,
    required this.connectionStatusColor,
    required this.dateTimeString,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 0),
      child: Column(
        children: [
          // Baris Atas (tetap sama)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (topLeftText != null)
                Text(
                  topLeftText!,
                  style: AppStyles.getAncizarStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                )
              else
                const SizedBox(width: 24),
              if (topCenterWidget != null)
                topCenterWidget!
              else
                const SizedBox.shrink(),
              if (topRightWidget != null)
                topRightWidget!
              else
                const SizedBox(width: 24),
            ],
          ),

          const SizedBox(height: 30),

          // Ikon Aplikasi Utama (tetap sama)
          Container(
            width: mainIconContainerSize,
            height: mainIconContainerSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: mainIconBorderColor,
                width: mainIconBorderWidth,
              ),
            ),
            child: Icon(
              mainIconData,
              color: mainIconColor,
              size: mainIconSize,
            ),
          ),

          const SizedBox(height: 20),

          // Teks "Welcome" (tetap sama)
          Text(
            welcomeText,
            style: AppStyles.getAncizarStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 8),

          // Baris Status: Indikator, Status (Ancizar Font), Tanggal & Waktu (Digital Font)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center, // Untuk alignment vertikal jika font berbeda ukuran
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: connectionStatusColor,
                ),
              ),
              const SizedBox(width: 6),
              // Teks Status ("Online") dengan font Ancizar
              Text(
                '$connectionStatusText ', // Tambahkan spasi agar ada jarak dengan tanggal
                style: AppStyles.getAncizarStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              // Teks Tanggal & Waktu dengan font DigitalClock
              Text(
                dateTimeString, // Format: "30 May 2025 - 19:03"
                style: AppStyles.getDigitalClockStyle( // Menggunakan gaya font digital baru
                  fontSize: 14, // Sesuaikan ukuran font agar serasi
                  color: Colors.black54, // Sesuaikan warna jika perlu (gambar menunjukkan warna sama)
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}