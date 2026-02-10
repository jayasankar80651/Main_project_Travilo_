import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:travilo_project/Admin_Screen.dart';
import 'package:travilo_project/Sign_In_Screen.dart';
import 'package:travilo_project/User_Home_Screen.dart';

class AuthGatePage extends StatelessWidget {
  const AuthGatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          final email = snapshot.data!.email;

          if (email == "admin@gmail.com") {
            return AdminPage();
          } else {
            return UserHomePage();
          }
        }

        return LoginPage();
      },
    );
  }
}
