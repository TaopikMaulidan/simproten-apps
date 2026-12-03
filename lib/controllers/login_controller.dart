import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final tempStorage = GetStorage();

  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    if (emailController.text.trim().isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Email dan password tidak boleh kosong!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[400],
        colorText: Colors.white,
      );
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {
          'Accept': 'application/json',
        },
        body: {
          'email': emailController.text.trim(),
          'password': passwordController.text,
        },
      );

      final responseBody = jsonDecode(response.body);
      debugPrint('Response Body: $responseBody');

      if (response.statusCode == 200 && responseBody['access_token'] != null) {
        await tempStorage.write('user', responseBody['user']);
        await tempStorage.write('token', responseBody['access_token']);

        Get.snackbar(
          'Sukses',
          responseBody['message'] ?? 'Login berhasil!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green[600],
          colorText: Colors.white,
        );

        Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar(
          'Login Gagal',
          responseBody['message'] ?? 'Periksa kembali email dan password Anda.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange[700],
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Koneksi gagal: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[400],
        colorText: Colors.white,
      );
    }
  }
}