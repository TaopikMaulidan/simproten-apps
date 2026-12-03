import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';

class UserView extends StatelessWidget {
  const UserView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();

    final userList = [
      {'nama': 'ncam', 'email': 'ncam@gmail.com', 'role': 'User', 'status': 'Aktif'},
      {'nama': 'asmaul', 'email': 'ciamistasikmalaya5@gmail.com', 'role': 'User', 'status': 'Aktif'},
      {'nama': 'Taufiq Maulidan', 'email': 'taufiq55maulidan@gmail.com', 'role': 'User', 'status': 'Aktif'},
      {'nama': 'bima', 'email': 'bima@gmail.com', 'role': 'Manager', 'status': 'Aktif'},
      {'nama': 'iim', 'email': 'iim@gmail.com', 'role': 'Admin', 'status': 'Aktif'},
      {'nama': 'atep', 'email': 'atep@gmail.com', 'role': 'User', 'status': 'Aktif'},
      {'nama': 'deris', 'email': 'deris@gmail.com', 'role': 'User', 'status': 'Aktif'},
      {'nama': 'arvin', 'email': 'arvin@bowo.com', 'role': 'User', 'status': 'Aktif'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Halaman User'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
      ),
      body: Obx(() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Pengguna Terdaftar',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '${controller.totalUsers.value} User',
                  style: const TextStyle(
                    color: Color(0xFF00AA13),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...userList.map((user) => Card(
            color: Colors.white,
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFFEEEEEE)),
            ),
            child: ListTile(
              leading: Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFE8F5E9),
                ),
                child: const Icon(Icons.person, color: Color(0xFF00AA13), size: 24),
              ),
              title: Text(
                user['nama']!,
                style: const TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${user['email']} • ${user['role']}',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  user['status']!,
                  style: const TextStyle(
                    color: Color(0xFF00AA13),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          )),
        ],
      )),
    );
  }
}
