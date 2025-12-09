<!-- Banner Project -->
<p align="center">
  <img src="assets/images/banner.png" alt="GasLeak App Banner" width="70%">
</p>

<h1 align="center">🔶 GasLeak — Smart LPG Leak Detection App</h1>

<p align="center">
  <b>Real-time monitoring • Firebase Powered • IoT + Mobile App Integration</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.24-blue?style=for-the-badge&logo=flutter">
  <img src="https://img.shields.io/badge/Firebase-Realtime%20DB-orange?style=for-the-badge&logo=firebase">
  <img src="https://img.shields.io/badge/Platform-Android-green?style=for-the-badge&logo=android">
</p>

---

## ✨ Overview

**GasLeak** adalah aplikasi Flutter untuk mendeteksi dan memonitor kebocoran gas LPG secara *real-time*, terhubung langsung dengan sensor berbasis **ESP32 / Wemos D1 R32**.  
Aplikasi ini memberikan notifikasi otomatis saat kondisi gas mencapai level berbahaya.

---

## 📱 Preview Aplikasi

| Home Screen | Status Gas | Warning Alert |
|-------------|-------------|----------------|
| <img src="assets/images/home.png" width="250"> | <img src="assets/images/sensor.png" width="250"> | <img src="assets/images/warning.png" width="250"> |

> Tempatkan gambar pada folder: `assets/images/`

---

## 🌟 Fitur Unggulan

### 🔥 Real-time Gas Monitoring  
Pantau level gas secara live melalui Firebase Realtime Database.

### 🔔 Notifikasi Bahaya  
Saat nilai sensor > **1000**, pengguna otomatis mendapat peringatan.

### 🧪 Monitoring Berat LPG (Opsional)  
Integrasi sensor load cell + HX711 untuk menghitung sisa isi tabung.

### 📊 Visualisasi Lengkap  
- Indicator level gas  
- Pie chart level LPG  
- Status warna: Safe / Warning / Danger

### ⚙️ IoT Control  
Dapat terhubung ke servo atau aktuator.

---

## 🔧 Arsitektur Sistem


