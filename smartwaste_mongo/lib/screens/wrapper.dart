import 'package:flutter/material.dart';
import 'package:smartwaste_mongo/services/auth.dart';
import 'package:smartwaste_mongo/screens/home/home.dart';
import 'package:smartwaste_mongo/screens/aunthenticate/authenticate.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService auth = AuthService();

    return FutureBuilder(
      future: auth.getUser(), // Check if user is logged in
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // If logged in → go to Home page
        if (snapshot.data != null) {
          return const Home();
        }

        // If NOT logged in → go to Authenticate page
        return const Aunthenticate();
      },
    );
  }
}
