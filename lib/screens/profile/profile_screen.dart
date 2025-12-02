import 'package:flutter/material.dart';
import 'package:lokatick_app/constants/app_colors.dart';
import 'package:lokatick_app/screens/profile/change_password_screen.dart';
import 'package:lokatick_app/screens/profile/purchase_history_screen.dart';
import 'package:lokatick_app/screens/profile/about_screen.dart';
import 'package:lokatick_app/screens/profile/delete_account_screen.dart';
import 'package:lokatick_app/screens/profile/edit_profile_screen.dart';
import 'package:lokatick_app/screens/profile/faq_screen.dart';
//import 'package:lokatick_app/screens/login/login_screen.dart'; // Pastikan ini path LoginScreen-mu

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),

            const SizedBox(height: 20),

            // SECTION: AKUN
            _buildMenuSection(
              context: context,
              title: 'Akun',
              items: [
                _MenuItem('Edit Profile', Icons.person, const EditProfilePage()),
                _MenuItem('Change Password', Icons.lock, const ChangePasswordPage()),
              ],
            ),

            // SECTION: INFORMASI
            _buildMenuSection(
              context: context,
              title: 'Informasi',
              items: [
                _MenuItem('Riwayat Pembelian', Icons.history, const PurchaseHistoryPage()),
                _MenuItem('FAQ', Icons.help_center, const FAQScreen()),
                _MenuItem('Tentang Aplikasi', Icons.info, const AboutScreen()),
              ],
            ),

            // SECTION: LAINNYA
            _buildMenuSection(
              context: context,
              title: 'Lainnya',
              items: [
                _MenuItem('Delete Akun', Icons.delete, const DeleteAccountPage()),
                _MenuItem.custom(
                  label: 'Logout',
                  icon: Icons.logout,
                  onTap: (ctx) {
                    showDialog(
                      context: ctx,
                      barrierDismissible: false, // Supaya tidak bisa tap di luar untuk tutup
                      builder: (dialogCtx) => AlertDialog(
                        title: const Text('Konfirmasi Logout'),
                        content: const Text('Apakah Anda yakin ingin logout?'),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(dialogCtx).pop(); // Tutup dialog
                            },
                            child: const Text('Batal'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(dialogCtx).pop(); // Tutup dialog dulu
                              // Langsung navigasi ke halaman login
                              Navigator.of(ctx).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => const LoginScreen(),
                                ),
                              );
                            },
                            child: const Text('Ya'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// HEADER
// ============================================================

Widget _buildHeader(BuildContext context) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.only(bottom: 30),
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          AppColors.deepRed,
          AppColors.darkPink,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(25),
        bottomRight: Radius.circular(25),
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 60),
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white,
            backgroundImage: AssetImage('assets/images/profile.jpg'),
          ),
          const SizedBox(height: 12),
          const Text(
            "Nama Pengguna",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "email@example.com",
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    ),
  );
}

// ============================================================
// MENU SECTION
// ============================================================

Widget _buildMenuSection({
  required BuildContext context,
  required String title,
  required List<_MenuItem> items,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      Card(
        elevation: 1,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: items.map((item) {
            if (item.onTap != null) {
              return InkWell(
                onTap: () => item.onTap!(context),
                child: ListTile(
                  leading: Icon(item.icon, color: AppColors.deepRed),
                  title: Text(item.label),
                  trailing: const Icon(Icons.chevron_right),
                ),
              );
            } else {
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => item.page!),
                  );
                },
                child: ListTile(
                  leading: Icon(item.icon, color: AppColors.deepRed),
                  title: Text(item.label),
                  trailing: const Icon(Icons.chevron_right),
                ),
              );
            }
          }).toList(),
        ),
      ),
      const SizedBox(height: 12),
    ],
  );
}

// ============================================================
// MODEL MENU ITEM
// ============================================================

class _MenuItem {
  final String label;
  final IconData icon;
  final Widget? page;
  final void Function(BuildContext context)? onTap;

  _MenuItem(this.label, this.icon, this.page) : onTap = null;

  _MenuItem.custom({
    required this.label,
    required this.icon,
    required this.onTap,
  }) : page = null;
}
