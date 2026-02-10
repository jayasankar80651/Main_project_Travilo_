import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditPage extends StatefulWidget {
  final String docId;
  final QueryDocumentSnapshot data;

  const EditPage({super.key, required this.docId, required this.data});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  TextEditingController descriptionController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  File? newImage;
  String? existingPath;

  @override
  void initState() {
    super.initState();

    var data = widget.data.data() as Map<String, dynamic>;
    descriptionController.text = data['description'] ?? '';
    placeController.text = data['place'] ?? '';
    dateController.text = data['date'] ?? '';
    existingPath = data['imagePath'] ?? '';
  }

  Future pickNewImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        newImage = File(pickedFile.path);
      });
    }
  }

  Future updateMoment() async {
    try {
      await FirebaseFirestore.instance
          .collection("Travilo")
          .doc(widget.docId)
          .update({
            "description": descriptionController.text,
            "place": placeController.text,
            "date": dateController.text,

            "imagePath": newImage != null ? newImage!.path : existingPath,
          });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Moment Updated Successfully"),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      print("Update Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Moment",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigoAccent,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickNewImage,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.indigoAccent, width: 1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: newImage != null
                      ? Image.file(newImage!, fit: BoxFit.cover)
                      : (existingPath != null &&
                                File(existingPath!).existsSync()
                            ? Image.file(File(existingPath!), fit: BoxFit.cover)
                            : const Icon(
                                Icons.add_a_photo,
                                size: 50,
                                color: Colors.indigoAccent,
                              )),
                ),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: placeController,
              decoration: const InputDecoration(
                labelText: "Place",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(
                labelText: "Date",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent,
                ),
                onPressed: updateMoment,
                child: const Text(
                  "Update Moment",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
