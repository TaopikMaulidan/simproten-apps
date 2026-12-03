import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Profil Pengguna'),
        elevation: 0.5,
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final currentAvatar =
              controller.avatarList[controller.selectedAvatarIndex.value];

          return RefreshIndicator(
            onRefresh: () => controller.fetchUserProfile(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 12),

   
                InkWell(
                  onTap: () => _showPhotoDialog(context, controller),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 12.0),
                    child: Row(
                      children: [
                        // Foto Profil Avatar
                        Stack(
                          children: [
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: currentAvatar['bg'] as Color,
                                border: Border.all(
                                  color: currentAvatar['border'] as Color,
                                  width: 2.5,
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  currentAvatar['icon'] as IconData,
                                  size: 46,
                                  color: currentAvatar['iconColor'] as Color,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF00AA13),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.edit,
                                  size: 13,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        // Informasi Nama & Email (Pengganti Bintang)
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.displayName,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.email_outlined,
                                    size: 14,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      controller.displayEmail,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey[700],
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Peran: ${controller.displayRole}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          color: Colors.grey,
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),
                const SizedBox(height: 8),

                // --- Menu Profil yang Diminta ---
                // 1. Rubah Username dan Password
                _buildMenuItem(
                  icon: Icons.lock_reset,
                  iconColor: const Color(0xFF00AA13),
                  title: 'Rubah Username dan Password',
                  subtitle: 'Ganti nama pengguna dan perbarui kata sandi',
                  onTap: () =>
                      _showChangeCredentialsBottomSheet(context, controller),
                ),
                _buildDivider(),

                // 2. Kebijakan Privasi
                _buildMenuItem(
                  icon: Icons.privacy_tip_outlined,
                  iconColor: Colors.blue[700]!,
                  title: 'Kebijakan Privasi',
                  subtitle: 'Syarat penggunaan dan perlindungan data pengguna',
                  onTap: () => _showPrivacyPolicyModal(context),
                ),
                _buildDivider(),

                // 3. Log Out
                _buildMenuItem(
                  icon: Icons.logout,
                  iconColor: Colors.red[700]!,
                  title: 'Log Out',
                  subtitle: 'Keluar dari akun Anda di perangkat ini',
                  titleColor: Colors.red[700],
                  onTap: () => _showLogoutConfirmDialog(context, controller),
                ),
                _buildDivider(),

                const SizedBox(height: 30),
              ],
            ),
          );
        }),
      ),
    );
  }

  static Widget _buildMenuItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    Color? titleColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: titleColor ?? Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFFBDBDBD),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 0.8,
      indent: 16.0,
      endIndent: 16.0,
      color: Color(0xFFF0F0F0),
    );
  }

  // Dialog untuk melihat dan merubah foto profil
  void _showPhotoDialog(BuildContext context, ProfileController controller) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Foto Profil',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // Pratinjau Foto Profil Besar
              Obx(() {
                final currentAvatar =
                    controller.avatarList[controller.selectedAvatarIndex.value];
                return Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: currentAvatar['bg'] as Color,
                    border: Border.all(
                      color: currentAvatar['border'] as Color,
                      width: 4,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      currentAvatar['icon'] as IconData,
                      size: 70,
                      color: currentAvatar['iconColor'] as Color,
                    ),
                  ),
                );
              }),
              const SizedBox(height: 16),
              const Text(
                'Pilih / Rubah Foto Profil:',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              // Pilihan rubah avatar
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(controller.avatarList.length, (index) {
                  final item = controller.avatarList[index];
                  return GestureDetector(
                    onTap: () => controller.changeAvatar(index),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: item['bg'] as Color,
                        border: Border.all(
                          color: item['border'] as Color,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          item['icon'] as IconData,
                          size: 26,
                          color: item['iconColor'] as Color,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Tutup'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // BottomSheet untuk Rubah Username dan Password
  void _showChangeCredentialsBottomSheet(
      BuildContext context, ProfileController controller) {
    final usernameController =
        TextEditingController(text: controller.displayName);
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const Text(
                'Rubah Username dan Password',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username Baru',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: oldPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password Lama',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: newPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password Baru',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock_reset),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.updateUsernameAndPassword(
                      newUsername: usernameController.text,
                      oldPassword: oldPasswordController.text,
                      newPassword: newPasswordController.text,
                    );
                  },
                  child: const Text('Simpan Perubahan'),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  // Modal untuk Kebijakan Privasi
  void _showPrivacyPolicyModal(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const Row(
                children: [
                  Icon(Icons.privacy_tip_outlined, color: Color(0xFF00AA13)),
                  SizedBox(width: 8),
                  Text(
                    'Kebijakan Privasi',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text(
                '1. Pengumpulan Informasi:\n'
                'Aplikasi Sistem Manajemen Produksi Konten hanya mengumpulkan data akun pengguna seperti nama, alamat email, dan data reservasi ruangan untuk kebutuhan operasional produksi konten digital.\n\n'
                '2. Penggunaan Data:\n'
                'Data pengguna digunakan secara eksklusif untuk otentikasi login, pengelolaan jadwal syuting/studio, serta pelaporan aktivitas produksi.\n\n'
                '3. Keamanan Akun:\n'
                'Seluruh token akses diamankan menggunakan protokol Bearer Token terenkripsi dan disimpan secara lokal pada perangkat pengguna.\n\n'
                '4. Perlindungan Privasi:\n'
                'Kami tidak membagikan informasi pribadi atau rekaman produksi kepada pihak ketiga tanpa izin resmi.',
                style: TextStyle(fontSize: 13, height: 1.5, color: Colors.black87),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Saya Mengerti'),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  // Dialog Konfirmasi Logout
  void _showLogoutConfirmDialog(
      BuildContext context, ProfileController controller) {
    Get.defaultDialog(
      title: 'Konfirmasi Log Out',
      middleText: 'Apakah Anda yakin ingin keluar dari akun Anda?',
      textConfirm: 'Ya, Keluar',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red[600],
      onConfirm: () {
        Get.back();
        controller.logout();
      },
    );
  }
}
