import 'package:flutter/material.dart';
import 'package:lokatick_app/constants/app_colors.dart';
import 'package:lokatick_app/services/user_service.dart';
import 'package:shared_preferences/shared_preferences.dart';



class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final TextEditingController currentPass = TextEditingController();
  final TextEditingController newPass = TextEditingController();
  final TextEditingController confirmPass = TextEditingController();

  bool _obscure1 = true;
  bool _obscure2 = true;
  bool _obscure3 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.deepRed,
        foregroundColor: AppColors.white,
        title: const Text("Change Password"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildPasswordField(
              controller: currentPass,
              label: "Current Password",
              obscure: _obscure1,
              toggle: () {
                setState(() => _obscure1 = !_obscure1);
              },
            ),

            const SizedBox(height: 16),

            _buildPasswordField(
              controller: newPass,
              label: "New Password",
              obscure: _obscure2,
              toggle: () {
                setState(() => _obscure2 = !_obscure2);
              },
            ),

            const SizedBox(height: 16),

            _buildPasswordField(
              controller: confirmPass,
              label: "Confirm Password",
              obscure: _obscure3,
              toggle: () {
                setState(() => _obscure3 = !_obscure3);
              },
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _savePassword,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.deepRed,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Save",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool obscure,
    required VoidCallback toggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: IconButton(
          icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
          onPressed: toggle,
        ),
      ),
    );
  }

  void _savePassword() async {
    if (newPass.text != confirmPass.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password baru tidak cocok")),
      );
      return;
    }

    // Ambil userId dari SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt("user_id");

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User ID tidak ditemukan, login ulang")),
      );
      return;
    }

    // Loading indikator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    final result = await UserService().changePassword(
      userId: userId,
      currentPass: currentPass.text,
      newPass: newPass.text,
    );

    Navigator.pop(context); // tutup loading

    if (!result["status"]) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result["message"])));
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Password berhasil diperbarui")),
    );

    Navigator.pop(context);
  }
}
