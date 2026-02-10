import 'package:cloud_firestore/cloud_firestore.dart';

class Database {
  static Future addTravelDetails(
    Map<String, dynamic> travelinfo,
    String id,
  ) async {
    return await FirebaseFirestore.instance
        .collection("Travilo")
        .doc(id)
        .set(travelinfo);
  }

  static Future<Stream<QuerySnapshot>> getTravelDetails() async {
    return await FirebaseFirestore.instance.collection("Travilo").snapshots();
  }

  static Future deleteTravelDetails(String id) async {
    return await FirebaseFirestore.instance
        .collection("Travilo")
        .doc(id)
        .delete();
  }

  static Stream<QuerySnapshot> getUserMomentl(String uid) {
    return FirebaseFirestore.instance
        .collection("Travilo")
        .where("uid", isEqualTo: uid)
        .snapshots();
  }
}
