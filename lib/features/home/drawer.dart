import 'package:flutter/material.dart';
import 'package:gym_app/core/firestore_service.dart';
import 'package:gym_app/features/auth/auth_service.dart';
import 'package:gym_app/routes/app_route.dart';

class drawer_1 extends StatefulWidget {
  const drawer_1({super.key});

  @override
  State<drawer_1> createState() => _drawer_1State();
}

class _drawer_1State extends State<drawer_1> {
  Map<String, dynamic>? userData;
  bool isloading = true;

  @override
  void initState() {
    super.initState();
    loaduserdata();
  }

  void loaduserdata() async {
    try {
      final data = await FirestoreService().getuserdata();
      setState(() {
        userData = data;
        isloading = false;
      });
    } catch (e) {
      setState(() {
        isloading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF2E7D32)),
            accountName: Text(
              userData?["username"]?.toUpperCase() ?? "User",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(userData?["email"] ?? "Loading..."),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 45, color: Color(0xFF2E7D32)),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline, color: Colors.green),
            title: Text("Gender: ${userData?["gender"] ?? "N/A"}"),
          ),
          ListTile(
            leading: const Icon(Icons.cake_outlined, color: Colors.green),
            title: Text("Age: ${userData?["age"] ?? "N/A"} Years"),
          ),
          ListTile(
            leading: const Icon(Icons.height, color: Colors.green),
            title: Text("Height: ${userData?["height"] ?? "N/A"} cm"),
          ),
          ListTile(
            leading: const Icon(Icons.monitor_weight_outlined, color: Colors.green),
            title: Text("Weight: ${userData?["weight"] ?? "N/A"} kg"),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout"),
            onTap: () async {
              await AuthService().signOut();
              if (mounted) {
                Navigator.pushNamedAndRemoveUntil(
                    context, approuter.signup, (route) => false);
              }
            },
          ),
        ],
      ),
    );
  }
}
