import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class DashboardController extends GetxController {
  final tempStorage = GetStorage();
  final token = ''.obs;
  final username = ''.obs;
  final email = ''.obs;

  final isLoading = false.obs;
  final totalUsers = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final tersedia = 0.obs;

  // Tab bar state GetX
  final selectedIndex = 0.obs;
  final tabIndex = 0.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
    tabIndex.value = index;
  }

  void changeTabIndex(int index) {
    changeTab(index);
  }

  Map<String, dynamic> user = {};

  @override
  void onInit() {
    super.onInit();
    token.value = tempStorage.read<String>('token') ?? '';
    final storedUser = tempStorage.read('user');
    user = storedUser is Map
        ? Map<String, dynamic>.from(storedUser)
        : <String, dynamic>{};
    username.value = user['name']?.toString() ?? '';
    email.value = user['email']?.toString() ?? '';
    fetchDashboard();
  }

  Future<void> fetchDashboard() async {
    if (token.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Token tidak ditemukan. Silakan login kembali.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[400],
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/dashboard'),
        headers: {
          'Authorization': 'Bearer ${token.value}',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is! Map<String, dynamic>) {
          throw const FormatException('Format respons dashboard tidak valid.');
        }
        totalUsers.value = decoded['totalUser'] ?? 0;
        totalRuangan.value = decoded['totalRuangan'] ?? 0;
        totalBooking.value = decoded['totalBooking'] ?? 0;
        tersedia.value = decoded['totalRuanganTersedia'] ?? 0;
      } else {
        Get.snackbar(
          'Gagal memuat dashboard',
          'Server merespons dengan kode ${response.statusCode}.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      debugPrint('Gagal mengambil data dashboard: $e');
      Get.snackbar(
        'Gagal memuat dashboard',
        'Periksa koneksi dan alamat server, lalu coba lagi.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      if (token.value.isNotEmpty) {
        await http.post(
          Uri.parse('http://127.0.0.1:8000/api/logout'),
          headers: {
            'Authorization': 'Bearer ${token.value}',
            'Accept': 'application/json',
          },
        );
      }
    } catch (_) {
      // Tetap bersihkan sesi lokal jika server tidak merespons
    } finally {
      await tempStorage.remove('token');
      await tempStorage.remove('user');
      Get.offAllNamed('/login');
    }
  }
}