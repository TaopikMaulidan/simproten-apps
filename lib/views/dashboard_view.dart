import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';
import 'ruangan_view.dart';
import 'user_view.dart';
import 'booking_view.dart';
import 'profile_view.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value.clamp(0, 4),
          children: [
            _buildBeranda(context),
            const RuanganView(),
            const UserView(),
            const BookingView(),
            const ProfileView(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.selectedIndex.value.clamp(0, 4),
          onTap: (index) => controller.changeTab(index),
          selectedItemColor: const Color(0xFF00AA13),
          unselectedItemColor: Colors.grey[600],
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          backgroundColor: Colors.white,
          elevation: 8,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.meeting_room_outlined),
              activeIcon: Icon(Icons.meeting_room),
              label: 'Ruangan',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.people),
              label: 'User',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined),
              activeIcon: Icon(Icons.calendar_today),
              label: 'Booking',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              activeIcon: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF00AA13),
                ),
                child: const Icon(Icons.person, size: 16, color: Colors.white),
              ),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBeranda(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        title: Obx(
          () => Text(
            'Hai, ${controller.username.value.isNotEmpty ? controller.username.value : "User"}',
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFF00AA13)),
            onPressed: () => controller.fetchDashboard(),
            tooltip: 'Segarkan',
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            onPressed: () => controller.logout(),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF00AA13)),
          );
        }

        final totalUsers = controller.totalUsers.value;
        final totalRuangan = controller.totalRuangan.value;
        final totalBooking = controller.totalBooking.value;
        final tersedia = controller.tersedia.value;

        return RefreshIndicator(
          color: const Color(0xFF00AA13),
          onRefresh: () => controller.fetchDashboard(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Baris 1: Total User & Total Ruangan
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricCard(
                        title: 'Total User',
                        value: '$totalUsers',
                        subtitle: 'Pengguna terdaftar',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildMetricCard(
                        title: 'Total Ruangan',
                        value: '$totalRuangan',
                        subtitle: '$tersedia ruangan tersedia',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Baris 2: Total Booking & Ruangan Tersedia
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricCard(
                        title: 'Total Booking',
                        value: '$totalBooking',
                        subtitle: 'Sesi terbooking',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildMetricCard(
                        title: 'Ruangan Tersedia',
                        value: '$tersedia',
                        subtitle: 'Siap digunakan',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Card Statistik (Statistik Booking)
                _buildChartCard(
                  totalBooking: totalBooking,
                  totalRuangan: totalRuangan,
                  tersedia: tersedia,
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard({
    required int totalBooking,
    required int totalRuangan,
    required int tersedia,
  }) {
    final double peakHeight = 110.0;
    final double bar1Height = 45.0;
    final double bar2Height = 40.0;
    final double bar4Height = (totalBooking * 5.0).clamp(40.0, 85.0);
    final double bar5Height = (tersedia * 1.6).clamp(30.0, 60.0);
    final double bar6Height = (totalRuangan * 0.7).clamp(25.0, 40.0);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Statistik Booking',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),

          // Area Grafik Bar
          SizedBox(
            height: 160,
            child: Stack(
              children: [
                // Callout teks angka puncak di atas bar ke-3
                Positioned(
                  left: 64,
                  top: 8,
                  child: Text(
                    '$totalBooking Sesi',
                    style: const TextStyle(
                      color: Color(0xFF00AA13),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Batang-batang grafik (Bar Chart Hijau Default)
                Positioned(
                  bottom: 24,
                  left: 0,
                  right: 0,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const SizedBox(width: 4),
                      _buildBar(height: bar1Height),
                      const SizedBox(width: 8),
                      _buildBar(height: bar2Height),
                      const SizedBox(width: 8),
                      _buildBar(height: peakHeight), // Bar Puncak
                      const SizedBox(width: 8),
                      _buildBar(height: bar4Height),
                      const SizedBox(width: 8),
                      _buildBar(height: bar5Height),
                      const SizedBox(width: 8),
                      _buildBar(height: bar6Height),
                      const Expanded(child: SizedBox()), // Sisa area kosong hingga 8PM
                    ],
                  ),
                ),

                // Garis dasar horizontal
                Positioned(
                  bottom: 22,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 1.5,
                    color: const Color(0xFFE0E0E0),
                  ),
                ),

                // Label X-Axis (8AM, 12PM, 4PM, 8PM)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '8AM',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                      Text(
                        '12PM',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                      Text(
                        '4PM',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                      Text(
                        '8PM',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBar({required double height}) {
    return Container(
      width: 26,
      height: height,
      decoration: const BoxDecoration(
        color: Color(0xFF00AA13),
        borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
      ),
    );
  }
}
