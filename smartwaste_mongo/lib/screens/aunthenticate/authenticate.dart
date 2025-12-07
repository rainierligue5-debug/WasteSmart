import 'package:flutter/material.dart';
import 'package:smartwaste_mongo/screens/aunthenticate/register.dart';
import 'package:smartwaste_mongo/screens/aunthenticate/sign_in.dart';

class Aunthenticate extends StatefulWidget {
  const Aunthenticate({super.key});

  @override
  State<Aunthenticate> createState() => _AunthenticateState();
}

class _AunthenticateState extends State<Aunthenticate> {
  bool showSignIn = true;
  void toggleView() {
    setState(() => showSignIn = !showSignIn);
  }

  @override
  Widget build(BuildContext context) {
    if (showSignIn) {
      return Signin(toggleView: toggleView);
    } else {
      return Register(toggleView: toggleView);
    }
  }
}
