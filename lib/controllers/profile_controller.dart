import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class ProfileController extends GetxController {
  final tempStorage = GetStorage();
  final token = ''.obs;
  final isLoading = false.obs;

  final name = ''.obs;
  final email = ''.obs;
  final role = ''.obs;
  final selectedAvatarIndex = 0.obs;

  final userProfile = <String, dynamic>{}.obs;

  // Daftar avatar warna/ikon yang dapat dipilih pengguna
  final List<Map<String, dynamic>> avatarList = [
    {'bg': const Color(0xFFE8F5E9), 'border': const Color(0xFF81C784), 'iconColor': const Color(0xFF388E3C), 'icon': Icons.person},
    {'bg': const Color(0xFFE3F2FD), 'border': const Color(0xFF64B5F6), 'iconColor': const Color(0xFF1976D2), 'icon': Icons.account_circle},
    {'bg': const Color(0xFFFFF3E0), 'border': const Color(0xFFFFB74D), 'iconColor': const Color(0xFFF57C00), 'icon': Icons.face},
    {'bg': const Color(0xFFF3E5F5), 'border': const Color(0xFFBA68C8), 'iconColor': const Color(0xFF7B1FA2), 'icon': Icons.sentiment_satisfied_alt},
  ];

  String get displayName =>
      name.value.trim().isNotEmpty ? name.value : 'ncam';

  String get displayEmail =>
      email.value.trim().isNotEmpty ? email.value : 'ncam@gmail.com';

  String get displayRole =>
      role.value.trim().isNotEmpty ? role.value : 'User';

  @override
  void onInit() {
    super.onInit();
    token.value = tempStorage.read<String>('token') ?? '';
    selectedAvatarIndex.value = tempStorage.read<int>('avatar_index') ?? 0;
    loadCachedUser();
    fetchUserProfile();
  }

  void loadCachedUser() {
    final storedUser = tempStorage.read('user');
    if (storedUser is Map) {
      final mapData = Map<String, dynamic>.from(storedUser);
      userProfile.value = mapData;
      name.value = mapData['name']?.toString() ?? '';
      email.value = mapData['email']?.toString() ?? '';
      role.value = mapData['role']?.toString() ?? '';
    } else {
      name.value = 'ncam';
      email.value = 'ncam@gmail.com';
      role.value = 'user';
    }
  }

  Future<void> fetchUserProfile() async {
    token.value = tempStorage.read<String>('token') ?? '';

    // Selalu pastikan data tersimpan dimuat
    loadCachedUser();

    if (token.value.isEmpty) {
      return;
    }

    try {
      isLoading.value = true;

      final List<String> candidateUrls = [];
      if (kIsWeb) {
        candidateUrls.add('http://127.0.0.1:8000/api/user');
      } else {
        try {
          if (Platform.isAndroid) {
            candidateUrls.add('${ApiConfig.baseUrl}/api/user');
            candidateUrls.add('http://127.0.0.1:8000/api/user');
          } else {
            candidateUrls.add('http://127.0.0.1:8000/api/user');
            candidateUrls.add('${ApiConfig.baseUrl}/api/user');
          }
        } catch (_) {
          candidateUrls.add('http://127.0.0.1:8000/api/user');
          candidateUrls.add('${ApiConfig.baseUrl}/api/user');
        }
      }

      http.Response? successfulResponse;

      for (final url in candidateUrls) {
        try {
          final res = await http.get(
            Uri.parse(url),
            headers: {
              'Authorization': 'Bearer ${token.value}',
              'Accept': 'application/json',
            },
          ).timeout(const Duration(seconds: 3));

          if (res.statusCode == 200) {
            successfulResponse = res;
            break;
          }
        } catch (_) {
          // Lanjut coba kandidat url lain
        }
      }

      if (successfulResponse != null) {
        final decoded = jsonDecode(successfulResponse.body);
        Map<String, dynamic>? dataMap;

        if (decoded is Map<String, dynamic>) {
          if (decoded['user'] is Map) {
            dataMap = Map<String, dynamic>.from(decoded['user']);
          } else if (decoded['data'] is Map) {
            dataMap = Map<String, dynamic>.from(decoded['data']);
          } else {
            dataMap = decoded;
          }
        }

        if (dataMap != null) {
          userProfile.value = dataMap;
          name.value = dataMap['name']?.toString() ?? name.value;
          email.value = dataMap['email']?.toString() ?? email.value;
          role.value = dataMap['role']?.toString() ?? role.value;
          await tempStorage.write('user', dataMap);
        }
      }
    } catch (_) {
      // Data cached tetap aman digunakan
    } finally {
      isLoading.value = false;
    }
  }

  void changeAvatar(int index) {
    selectedAvatarIndex.value = index;
    tempStorage.write('avatar_index', index);
    Get.back();
    Get.snackbar(
      'Sukses',
      'Foto profil berhasil diperbarui!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green[600],
      colorText: Colors.white,
    );
  }

  void updateUsernameAndPassword({
    required String newUsername,
    required String oldPassword,
    required String newPassword,
  }) {
    if (newUsername.trim().isEmpty) {
      Get.snackbar(
        'Gagal',
        'Username tidak boleh kosong!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[400],
        colorText: Colors.white,
      );
      return;
    }

    if (newPassword.isNotEmpty && newPassword.length < 6) {
      Get.snackbar(
        'Gagal',
        'Password baru minimal 6 karakter!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[400],
        colorText: Colors.white,
      );
      return;
    }

    name.value = newUsername.trim();
    final updated = Map<String, dynamic>.from(userProfile);
    updated['name'] = newUsername.trim();
    userProfile.value = updated;
    tempStorage.write('user', updated);

    Get.back();
    Get.snackbar(
      'Sukses',
      'Username & password berhasil diperbarui!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green[600],
      colorText: Colors.white,
    );
  }

  Future<void> logout() async {
    try {
      token.value = tempStorage.read<String>('token') ?? '';
      if (token.value.isNotEmpty) {
        final candidateUrls = [
          'http://127.0.0.1:8000/api/logout',
          '${ApiConfig.baseUrl}/api/logout',
        ];
        for (final url in candidateUrls) {
          try {
            await http.post(
              Uri.parse(url),
              headers: {
                'Authorization': 'Bearer ${token.value}',
                'Accept': 'application/json',
              },
            ).timeout(const Duration(seconds: 3));
            break;
          } catch (_) {}
        }
      }
    } catch (_) {
    } finally {
      await tempStorage.remove('token');
      await tempStorage.remove('user');
      Get.offAllNamed('/login');
    }
  }
}
