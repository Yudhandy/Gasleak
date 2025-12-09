<!-- Banner Project -->
<p align="center">
  <img src="assets/images/banner.png" alt="GasLeak App Banner" width="75%">
</p>

<h1 align="center">🔶 GasLeak — Smart LPG Leak Detection App</h1>

<p align="center">
  <b>Real-time monitoring • Firebase Powered • IoT + Mobile App Integration</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.24-blue?style=for-the-badge&logo=flutter">
  <img src="https://img.shields.io/badge/Firebase-Realtime%20DB-orange?style=for-the-badge&logo=firebase">
  <img src="https://img.shields.io/badge/Platform-Android-green?style=for-the-badge&logo=android">
  <img src="https://img.shields.io/badge/Status-Active Project-yellow?style=for-the-badge">
</p>

---

## ✨ Overview

**GasLeak** adalah aplikasi Flutter untuk mendeteksi dan memonitor kebocoran gas LPG secara *real-time* dengan integrasi Firebase dan perangkat IoT berbasis **ESP32 / Wemos D1 R32**.  
Aplikasi ini memberikan peringatan otomatis saat nilai gas mencapai level berbahaya.

---

## 📱 Preview Aplikasi

| Home Screen | Status Gas | Warning Alert |
|-------------|-------------|----------------|
| <img src="assets/images/home.png" width="250"> | <img src="assets/images/sensor.png" width="250"> | <img src="assets/images/warning.png" width="250"> |

> Simpan gambar ke dalam folder: `assets/images/`

---

## 🌟 Fitur Unggulan

### 🔥 Real-time Gas Monitoring  
Pantau level gas secara langsung melalui Firebase.

### 🔔 Notifikasi Bahaya Otomatis  
Jika sensor menunjukkan nilai di atas **1000**, aplikasi akan menampilkan *alert*.

### 📊 Visualisasi Sensor  
- Indikator level gas  
- Pie chart kapasitas LPG  
- Status warna: Safe, Warning, Danger  

### 🧪 Monitoring Berat LPG  
Menggunakan load cell + HX711 (opsional).

### ⚙️ Terintegrasi IoT  
Dapat mengontrol servo, aktuator, dan modul lainnya.

---

## 🔧 Arsitektur Sistem

MQ-2 / MQ-135 Sensor
│
▼
ESP32 / Wemos D1 R32
│ WiFi
▼
Firebase Realtime DB
│
▼
Flutter App
└── UI • Notifikasi • Kontrol


---

## 📂 Struktur Project



lib/
│
├── main.dart
├── sensor_data_widget.dart
│
├── widgets/
│ ├── gas_indicator.dart
│ ├── lpg_weight_chart.dart
│ └── status_card.dart
│
└── services/
└── firebase_service.dart


---

## 🚀 Instalasi & Setup

### 1️⃣ Clone Repository  
```sh
git clone https://github.com/username/gasleak.git

### 2️⃣ Install Dependency
flutter pub get

### 3️⃣ Setup Firebase

Tambahkan google-services.json ke folder:

android/app/


Aktifkan Realtime Database

Sesuaikan rules jika perlu

### 4️⃣ Jalankan Aplikasi
flutter run

🛠️ Hardware yang Digunakan

ESP32 Wemos D1 R32

Sensor Gas MQ-2 / MQ-135

Load Cell + HX711 (opsional)

Servo MG996R (opsional)

Firebase Realtime Database

🧾 Roadmap

 Realtime gas monitoring

 Firebase integration

 Local warning notification

 Realtime LPG weight chart

 Kontrol relay/servo dari aplikasi

 Menambahkan dark mode

 Desain UI terbaru

📄 License

Project ini dilisensikan di bawah MIT License.
