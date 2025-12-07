import 'package:flutter/material.dart';
import 'package:smartwaste_mongo/screens/wrapper.dart';
import 'package:smartwaste_mongo/services/auth.dart';

class SettingsPage extends StatelessWidget {
  final AuthService _auth = AuthService();

  SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: OutlinedButton.icon(
          icon: const Icon(Icons.logout, color: Colors.red),
          label: const Text(
            'Log Out',
            style: TextStyle(color: Colors.red, fontSize: 16),
          ),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Colors.red),
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () async {
            await _auth.logout(); // Clear token

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const Wrapper()),
              (route) => false,
            );
          },
        ),
      ),
    );
  }
}
