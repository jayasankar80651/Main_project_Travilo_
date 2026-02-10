import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:travilo_project/AuthGate.dart';


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  void pushing() {
    Future.delayed(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => AuthGatePage ()),
      );
    });
  }

  void initState() {
    super.initState();
    pushing();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigoAccent,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              height: 170,
              width: 170,
              child: Lottie.asset('assets/images/Travel the world.json'),
            ),
          ),
          RichText(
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
        ],
      ),
    );
  }
}
