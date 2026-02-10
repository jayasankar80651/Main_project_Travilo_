import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:travilo_project/AuthGate.dart';


import 'package:travilo_project/User_Moments.dart';
import 'package:travilo_project/User_feedback.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final User? user = FirebaseAuth.instance.currentUser;

  Future<void> logOut(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (_) => const AuthGatePage()),
    (route) => false,
  );
   
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Padding(
        padding: const EdgeInsets.all(13.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: user?.photoURL != null
                  ? NetworkImage(user!.photoURL!)
                  : null,
              child: user?.photoURL == null
                  ? Icon(Icons.person, size: 40)
                  : null,
            ),
            SizedBox(height: 10),
            Text(
              user?.displayName ?? "",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              user?.email ?? "",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Spacer(),
            Divider(color: Colors.black),
            SizedBox(height: 5),
            ListTile(
              title: Text(
                "My Moments",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyMomentsPage(uid: user!.uid),
                  ),
                );
              },
            ),
            Divider(color: Colors.black),
            SizedBox(height: 5),
            ListTile(
              title: Text(
                " FeedBack",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>FeedbackPage()));
              },
            ),

            Divider(color: Colors.black),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.logout),
              trailing: Icon(Icons.arrow_forward_ios),
              title: Text(
                "Logout",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              onTap: () {
                logOut(context);
              },
            ),
            Divider(color: Colors.black),
            Spacer(),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
