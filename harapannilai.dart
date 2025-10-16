import 'dart:io';
import 'dart:async';

// Fungsi asinkron untuk menampilkan kata motivasi
// Menggunakan Future.delayed untuk mensimulasikan operasi yang memakan waktu (misalnya, mengambil data dari server)
Future<String> getKataMotivasi() async {
  // Simulasikan penundaan selama 2 detik
  await Future.delayed(Duration(seconds: 2)); 
  return 'Setiap hari adalah kesempatan untuk mengukir kisah yang lebih indah. Be Grateful!';
}

// Fungsi utama harus asinkron untuk bisa menggunakan 'await'
void main() async {
  // --- Data Diri ---
  print('=============================================');
  print('             DATA DIRI MAHASISWA             ');
  print('=============================================');
  print('Nama         : Ajiza Firdaus');
  print('NIM          : 23552011059');
  print('Departemen   : Teknik Informatika');
  print('---------------------------------------------');

  // --- List Mata Kuliah ---
  List<String> mataKuliah = [
    'Mobile Programming 2',
    'Web Programming 1',
    'Artificial Intelligence',
    'Network Security',
    'Information Security',
    'Personal Development',
    'Sistem Mikroprosesor',
    'Bahasa Indonesia',
  ];

  Map<String, String?> harapanNilai = {};

  print('Daftar Mata Kuliah yang Diampu:');
  for (int i = 0; i < mataKuliah.length; i++) {
    print('${i + 1}. ${mataKuliah[i]}');
  }
  print('---------------------------------------------');

  // --- Input Harapan Nilai ---
  print('Input Harapan Nilai (A/B/C) untuk Setiap Mata Kuliah:');

  for (String mk in mataKuliah) {
    stdout.write('Harapan Nilai untuk "$mk": ');
    // stdin.readLineSync() digunakan untuk input konsol
    String? inputNilai = stdin.readLineSync(); 
    harapanNilai[mk] = inputNilai?.toUpperCase();
  }

  // --- Tampilkan Rekap Harapan Nilai ---
  print('\n=============================================');
  print('            Rekap Harapan Nilai             ');
  print('===============================================');
  harapanNilai.forEach((mk, nilai) {
    print('${mk.padRight(35)} : ${nilai ?? 'Tidak Diisi'}');
  });
  print('---------------------------------------------');

  // --- Kata Motivasi (Asynchronous) ---
  print('\n** Pesan Motivasi (Sedang Diproses...) **');

  // Panggil fungsi asinkron dan tunggu hasilnya
  String motivasi = await getKataMotivasi(); 

  print('** Motivasi untuk Anda: **');
  print(motivasi);
  print('=============================================');
}