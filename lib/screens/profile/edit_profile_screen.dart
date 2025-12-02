import 'package:flutter/material.dart';
import 'package:lokatick_app/constants/app_colors.dart';
import 'package:lokatick_app/services/user_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  String name = "";
  String email = "";
  String phone = "";

  bool isLoading = false;

  int userId = 0; // dari SharedPreferences

  final TextEditingController tmpC = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUserId();
  }

  // AMBIL USER ID DAN DATA DARI SHAREDPREFERENCES
  Future<void> loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getInt("user_id") ?? 0;

    // Jika data user sudah ada dari login, load dulu
    name = prefs.getString("name") ?? "";
    email = prefs.getString("email") ?? "";
    phone = prefs.getString("phone") ?? "";

    setState(() {});

    // Lalu refresh ke server biar selalu up-to-date
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    if (userId == 0) return;

    setState(() => isLoading = true);

    final result = await UserService().getUserById(userId);

    if (result["status"] == true) {
      setState(() {
        name = result["data"]["name"];
        email = result["data"]["email"];
        phone = result["data"]["phone"];
      });

      // SIMPAN KE SHAREDPREFERENCES
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("name", name);
      prefs.setString("email", email);
      prefs.setString("phone", phone);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result["message"])));
    }

    setState(() => isLoading = false);
  }

  // EDIT FIELD
  void openEditor({
    required String title,
    required String initialValue,
    required Function(String) onSave,
    bool number = false,
  }) {
    tmpC.text = initialValue;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Edit $title",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              TextField(
                controller: tmpC,
                keyboardType:
                    number ? TextInputType.phone : TextInputType.text,
                decoration: InputDecoration(
                  labelText: title,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    onSave(tmpC.text.trim());
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.deepRed,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text("Simpan"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // SIMPAN PROFILE KE SERVER + SHAREDPREFERENCES
  void saveProfile() async {
    setState(() => isLoading = true);

    final result = await UserService().updateProfile(
      userId: userId,
      name: name,
      email: email,
      phone: phone,
    );

    setState(() => isLoading = false);

    if (result["status"] == true) {
      // UPDATE SHAREDPREFERENCES JUGA
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("name", name);
      prefs.setString("email", email);
      prefs.setString("phone", phone);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile updated successfully")),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result["message"])));
    }
  }

  Widget buildField({
    required String label,
    required String value,
    required VoidCallback onEdit,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  )),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          TextButton(
            onPressed: onEdit,
            child: const Text(
              "Edit",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: AppColors.deepRed,
        foregroundColor: Colors.white,
        title: const Text("Account Details"),
        actions: [
          if (!isLoading)
            TextButton(
              onPressed: saveProfile,
              child: const Text("Save", style: TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Account Detail",
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 14),

                        buildField(
                          label: "Phone Number",
                          value: phone,
                          onEdit: () => openEditor(
                            title: "Phone Number",
                            initialValue: phone,
                            number: true,
                            onSave: (v) => setState(() => phone = v),
                          ),
                        ),

                        const SizedBox(height: 14),

                        buildField(
                          label: "Email",
                          value: email,
                          onEdit: () => openEditor(
                            title: "Email",
                            initialValue: email,
                            onSave: (v) => setState(() => email = v),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("User Information",
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 14),

                        buildField(
                          label: "Full Name",
                          value: name,
                          onEdit: () => openEditor(
                            title: "Full Name",
                            initialValue: name,
                            onSave: (v) => setState(() => name = v),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
