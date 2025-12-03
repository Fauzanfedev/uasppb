import 'package:flutter/material.dart';
import 'package:lokatick_app/constants/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Wajib import ini
import '../auth/login_screen.dart'; // Pastikan path ini sesuai dengan file login kamu
import '../profile/about_screen.dart';
import '../profile/change_password_screen.dart';
import '../profile/delete_account_screen.dart';
import '../profile/edit_profile_screen.dart';
import '../profile/faq_screen.dart';
import '../profile/purchase_history_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Variabel Data
  String _userName = "Loading...";
  String _userEmail = "user@example.com";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // 1. FUNGSI AMBIL DATA
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('userName') ?? "Pengguna Baru";
      _userEmail = prefs.getString('userEmail') ?? "user@example.com";
    });
  }

  // 2. FUNGSI LOGOUT
  Future<void> _handleLogout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); 
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  // 3. DIALOG LOGOUT
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Konfirmasi Logout'),
        content: const Text('Yakin ingin keluar?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogCtx);
              _handleLogout();
            },
            child: const Text('Ya', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context, _userName, _userEmail),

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
                    _showLogoutDialog(ctx); 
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

Widget _buildHeader(BuildContext context, String name, String email) {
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
          Text(
            name,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            email,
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