import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  void register() {
    // 1. Validasi input kosong
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar(
        'Error', 
        'Semua kolom harus diisi!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[400],
        colorText: Colors.white,
      );
      return;
    }

    // 2. Tampilkan notifikasi sukses
    Get.snackbar(
      'Form Selesai',
      'API registrasi belum terhubung, silakan login.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green[600],
      colorText: Colors.white,
    );

    // 3. Pindah ke halaman login secara aman setelah 1 detik (agar snackbar sempat terlihat)
    Future.delayed(const Duration(seconds: 1), () {
      // Pastikan rute '/login' sudah terdaftar di main.dart, 
      // atau gunakan Get.back() jika Anda ingin kembali secara manual.
      Get.offAllNamed('/login'); 
    });
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}