import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:travilo_project/Edit_User_moment.dart';
import 'package:travilo_project/firebase_service.dart';

class MyMomentsPage extends StatefulWidget {
  final String uid;
  const MyMomentsPage({super.key, required this.uid});

  @override
  State<MyMomentsPage> createState() => _MyMomentsPageState();
}

class _MyMomentsPageState extends State<MyMomentsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: const Text(
          "My Moment",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigoAccent,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: StreamBuilder<QuerySnapshot>(
          stream: Database.getUserMomentl(widget.uid),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return Center(child: Text("No Moments Yet"));
            }
            final posts = snapshot.data!.docs;

            return GridView.builder(
              shrinkWrap: true,
              itemCount: posts.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                final post = posts[index];

                final data = post.data() as Map<String, dynamic>;

                final String Path = data["imagePath"] ?? '';
                final isOwner = data["uid"] == widget.uid;

                return ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Path.isNotEmpty && File(Path).existsSync()
                          ? Image.file(File(Path), fit: BoxFit.cover)
                          : Container(
                              color: Colors.grey[300],
                              child: Icon(Icons.image, color: Colors.grey[600]),
                            ),
                      if (isOwner)
                        Positioned(
                          top: 5,
                          right: 5,
                          child: InkWell(
                            onTap: () => _showOptions(context, post.id, post),
                            child: CircleAvatar(
                              radius: 14,
                              backgroundColor: Colors.black45,
                              child: Icon(
                                Icons.more_vert,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _showOptions(
    BuildContext context,
    String docId,
    QueryDocumentSnapshot post,
  ) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      context: context,
      builder: (context) {
        return Column(
          children: [
            ListTile(
              leading: Icon(Icons.edit),
              title: Text("Edit"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditPage(docId: docId, data: post),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: Colors.indigoAccent),
              title: Text("Delete"),
              onTap: () {
                Navigator.pop(context);
                _showDeleteDialog(context, docId);
              },
            ),
          ],
        );
      },
    );
  }

  _showDeleteDialog(BuildContext context, String id) async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Moment"),
          content: Text("Are you Sure! Did yo delete this moments?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Cancel",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await Database.deleteTravelDetails(id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Moment Delete Successfully"),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: Text(
                "Delete",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }
}
