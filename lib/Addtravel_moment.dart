import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:travilo_project/firebase_service.dart';

class AddTripMoment extends StatefulWidget {
  const AddTripMoment({super.key});

  @override
  State<AddTripMoment> createState() => _AddTripMomentState();
}

class _AddTripMomentState extends State<AddTripMoment> {
  TextEditingController descriptionController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  File? selectedImage;

  Future pickerImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  Future submitMoment() async {
    try{
    if (selectedImage == null ||
        descriptionController.text.isEmpty ||
        placeController.text.isEmpty ||
        dateController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Fill All Fields")));
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await Database.addTravelDetails({
      "description": descriptionController.text,
      "place": placeController.text,
      "date": dateController.text,
      "imagePath": selectedImage!.path,
      "uid": user.uid,
      "likes": [],
      "like": 0,
      "createdAt": Timestamp.now(),
    }, FirebaseFirestore.instance.collection("Travilo").doc().id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Moment added successfully"),
        backgroundColor: Colors.green,
      ),
    );   
    }catch(e){
      print("Error:$e");
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: $e")),
    );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(13.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickerImage,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey[300],
                ),
                child: selectedImage == null
                    ? Center(child: Icon(Icons.add_a_photo, size: 40))
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(selectedImage!, fit: BoxFit.cover),
                      ),
              ),
            ),
            Spacer(),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),
            Spacer(),
            TextField(
              controller: placeController,
              decoration: InputDecoration(
                labelText: "Place",
                border: OutlineInputBorder(),
              ),
            ),
            Spacer(),
            TextField(
              controller: dateController,
              decoration: InputDecoration(
                labelText: "Date",
                border: OutlineInputBorder(),
              ),
            ),

            Spacer(),

            Center(
              child: SizedBox(
                height: 45,
                width: 300,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                  ),
                  onPressed: submitMoment,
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
          ],
        ),
      ),
    );
  }
}
