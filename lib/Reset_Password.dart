import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:travilo_project/Sign_In_Screen.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController emailController = TextEditingController();
  bool isLoding = false;
  String? errorMessage;

  Future<void> SendForgotPasswordRestEmail() async {
    setState(() {
      isLoding = true;
      errorMessage = null;
    });
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );
      setState(() {
        isLoding = false;
      });
      _showDialog("Password reset email sent !.please check your inbox");
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoding = false;
      });
      _showDialog(e.message ?? "An error occured");
    }
  }

  void _showDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Notification"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: RichText(
          text: TextSpan(
            text: "TRAV",
            style: TextStyle(fontSize: 33, fontWeight: FontWeight.bold),

            children: <TextSpan>[
              TextSpan(
                text: "ILO",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.amberAccent,
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.indigoAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            Text(
              "Forgot Password!",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10,),
            Text(
              " Enter your email address to reset your password !",
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 30),
            TextField(
              controller: emailController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                label: Text("Email"),
                labelStyle: TextStyle(color: Colors.black),
                hintText: "Example@gmail.com",
                hintStyle: TextStyle(color: Colors.black),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 50),
            Center(
              child: SizedBox(
                height: 40,
                width: 250,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                  ),
                  onPressed: () {
                    if (emailController.text.trim().isNotEmpty) {
                      SendForgotPasswordRestEmail();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Email should not be empty"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  child: Text(
                    "Submit",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            Spacer(),
            Spacer(),
            Row(
              children: [
                Flexible(child: Divider(color: Colors.black)),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    "Have An Account ?",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                Flexible(child: Divider(color: Colors.black)),
              ],
            ),
            Spacer(),
            Center(
              child: SizedBox(
                height: 40,
                width: 250,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginPage(),
                      ),
                    );
                  },
                  child: Text("Login",style: TextStyle(fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,),),
                ),
              ),
            ),
            Spacer()
          ],
        ),
      ),
    );
  }
}
